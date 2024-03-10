From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrospy: init at 6.4.8
Date: Sun, 10 Mar 2024 17:58:32 +0000
Message-ID: <294110.rc1518921061@nixpkgs.nixlore.dev>
In-Reply-To: <294110.patch.74dc90c55f68@nixpkgs.nixlore.dev>
References: <294110@nixpkgs.nixlore.dev> <294110.patch.74dc90c55f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294110#discussion_r1518921061
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrospy/package.nix b/pkgs/by-name/re/retrospy/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      desktopName = "${e}";
> +      categories = [ "Utility" ];
> +      startupWMClass = e;
> +    }))
> +    executables;
> +
> +  meta = {
> +    description = "Live controller viewer for Nintendo consoles as well as many other retro consoles and computers.";

```suggestion
    description = "Live controller viewer for Nintendo consoles as well as many other retro consoles and computers";
```
