From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Tue, 26 Nov 2024 16:51:35 +0000
Message-ID: <358646.rc1858903926@nixpkgs.nixlore.dev>
In-Reply-To: <358646.patch.d36a3641485a@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev> <358646.patch.d36a3641485a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#discussion_r1858903926
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/userborn.nix b/nixos/tests/userborn.nix
> @@ -66,6 +66,11 @@ in
>              isNormalUser = true;
>              hashedPassword = newNormaloHashedPassword;
>            };
> +          normalo-disabled = {
> +            enable = false;
> +            isNormalUser = true;
> +            hashedPassword = newNormaloHashedPassword; # just to suppress the error, has no significance

What error? Can said error be suppressed for disabled users?
