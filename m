From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayqt: init at 0.2.0
Date: Wed, 01 Nov 2023 10:14:59 +0000
Message-ID: <263965.rc1378615008@nixpkgs.nixlore.dev>
In-Reply-To: <263965.patch.1fb9ffecd447@nixpkgs.nixlore.dev>
References: <263965@nixpkgs.nixlore.dev> <263965.patch.1fb9ffecd447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263965#discussion_r1378615008
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayqt/default.nix b/pkgs/development/libraries/wayqt/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  outputs = [ "out" "dev" ];
> +
> +  meta = {
> +    homepage = "https://gitlab.com/desktop-frameworks/wayqt";
> +    description = "Qt-based library to handle Wayland and Wlroots protocols to be used with any Qt project";
> +    maintainers = with lib.maintainers; [ atemu rewine ];

```suggestion
    maintainers = with lib.maintainers; [ rewine ];
```
