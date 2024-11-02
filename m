From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] u3-tool: 0.3 -> 1.0
Date: Sat, 02 Nov 2024 09:54:44 +0000
Message-ID: <351980.rc1826537718@nixpkgs.nixlore.dev>
In-Reply-To: <351980.patch.7496b4ce2e63@nixpkgs.nixlore.dev>
References: <351980@nixpkgs.nixlore.dev> <351980.patch.7496b4ce2e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351980#discussion_r1826537718
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u3/u3-tool/package.nix b/pkgs/by-name/u3/u3-tool/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +
> +  meta = with lib; {
> +    description = "Tool for controlling the special features of a 'U3 smart drive' USB Flash disk";
> +    homepage = "https://sourceforge.net/projects/u3-tool/";
> +    license = licenses.gpl2Plus;
> +    platforms = with platforms; linux;
> +    maintainers = with maintainers; [ makefu ];

```suggestion
  meta = {
    description = "Tool for controlling the special features of a 'U3 smart drive' USB Flash disk";
    homepage = "https://sourceforge.net/projects/u3-tool/";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ makefu ];
```
