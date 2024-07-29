From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 29 Jul 2024 13:09:15 +0000
Message-ID: <325541.rc1695199219@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1695199219
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/weblate.nix b/nixos/tests/web-apps/weblate.nix
> @@ -0,0 +1,121 @@
> [...]
> +          localDomain = "${serverDomain}";
> +          djangoSecretKeyFile = pkgs.writeText "weblate-django-secret" "thisissnakeoilsecretwithmorethan50characterscorrecthorsebatterystaple";
> +          # smtp = {
> +          #   enable = true;
> +          #   host = "localhost";
> +          #   user = "weblate@${serverDomain}";
> +          #   passwordFile = pkgs.writeText "weblate-smtp-pass" "thisissnakeoilpassword";
> +          # };

Should these commented sections be removed?

```suggestion
```
