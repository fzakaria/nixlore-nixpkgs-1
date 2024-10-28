From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenconfig: init at 0.1.0
Date: Mon, 28 Oct 2024 22:21:30 +0000
Message-ID: <334104.rc1819846561@nixpkgs.nixlore.dev>
In-Reply-To: <334104.patch.ed9d23079539@nixpkgs.nixlore.dev>
References: <334104@nixpkgs.nixlore.dev> <334104.patch.ed9d23079539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334104#discussion_r1819846561
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenconfig/package.nix b/pkgs/by-name/sc/screenconfig/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "Automatic configuration of connected screens/monitors";
> +    homepage = "https://github.com/jceb/screenconfig";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jceb ];
> +    mainProgram = "dex";

```suggestion
    mainProgram = "screenconfig";
```
