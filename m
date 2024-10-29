From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: init at 1.17.1
Date: Tue, 29 Oct 2024 02:25:07 +0000
Message-ID: <346698.rc1819989402@nixpkgs.nixlore.dev>
In-Reply-To: <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
References: <346698@nixpkgs.nixlore.dev> <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346698#discussion_r1819989402
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/deskflow/deskflow";
> +    description = "Share one mouse and keyboard between multiple computers on Windows, macOS and Linux";
> +    mainProgram = "deskflow";
> +    maintainers = with lib.maintainers; [ aucub ];
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.linux;

Upstream docs say that it's supported on pretty much any platform.

```suggestion
```

If our build is broken on some of those, you should instead set `broken` or `badPlatforms` (there currently isn't an agreed upon standard here, I prefer `broken`).
