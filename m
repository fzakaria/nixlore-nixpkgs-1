From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coder: add kylecarbs to maintainers
Date: Tue, 30 Apr 2024 01:05:33 +0000
Message-ID: <307867.rc1584004841@nixpkgs.nixlore.dev>
In-Reply-To: <307867.patch.14679b13eb8a@nixpkgs.nixlore.dev>
References: <307867@nixpkgs.nixlore.dev> <307867.patch.14679b13eb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307867#discussion_r1584004841
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -223,4 +223,5 @@ in {
>        };
>      };
>    };
> +  meta.maintainers = with maintainers; [ ghuntley urandom kylecarbs ];

```suggestion
  meta.maintainers = pkgs.coder.meta.maintainers;
```
