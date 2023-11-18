From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 05:41:14 +0000
Message-ID: <265783.rc1398099365@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738247371@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738247371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398099365
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +        };
> +      };
> +    };
> +  };
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [Silver-Golden];
> +  };

We already have `lib` in scope, and this can be made a lot more concise.
```suggestion
  meta.maintainers = with maintainers; [Silver-Golden];
```
