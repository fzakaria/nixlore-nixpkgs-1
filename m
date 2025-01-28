From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] di-tui: init at 1.11.1
Date: Tue, 28 Jan 2025 20:31:23 +0000
Message-ID: <370001.rc1932820719@nixpkgs.nixlore.dev>
In-Reply-To: <370001.patch.48d96f4be3f3@nixpkgs.nixlore.dev>
References: <370001@nixpkgs.nixlore.dev> <370001.patch.48d96f4be3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370001#discussion_r1932820719
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/di-tui/package.nix b/pkgs/by-name/di/di-tui/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  passthru.updateScript = pkgs.nix-update-script { };
> +
> +  meta = {
> +    description = "Simple terminal UI player for di.fm";
> +    homepage = "https://github.com/acaloiaro/di-tui";
> +    license = licenses.bsd2;
> +    maintainers = [ maintainers.acaloiaro ];

```suggestion
    license = lib.licenses.bsd2;
    maintainers = [ lib.maintainers.acaloiaro ];
```
To fix the evaluation failure
