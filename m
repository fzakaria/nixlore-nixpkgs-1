From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/prosody:_provide_an_(internal)_escape_hat?= =?utf-8?q?ch_for_overriding_the_=E2=80=A6?=
Date: Thu, 20 Jun 2024 10:03:58 +0000
Message-ID: <321061.rc1647326468@nixpkgs.nixlore.dev>
In-Reply-To: <321061.patch.12c6d79e7247@nixpkgs.nixlore.dev>
References: <321061@nixpkgs.nixlore.dev> <321061.patch.12c6d79e7247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321061#discussion_r1647326468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -716,6 +716,18 @@ in
> [...]
> +        description = "[Logging configuration](https://prosody.im/doc/logging). Marked internal until we can provide a syntax check or structured attributes";
> +        example = ''
> +          {
> +            { min = "warn"; to = "*syslog"; };
> +          }
> +        '';
> +      };
> +

```suggestion
        default = ''"*syslog"'';
        description = "See [Logging configuration](https://prosody.im/doc/logging) for more details";
        example = ''
          {
            { min = "warn"; to = "*syslog"; };
          }
        '';
      };
```
