From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Fri, 22 Dec 2023 20:58:37 +0000
Message-ID: <276106.rc1435344399@nixpkgs.nixlore.dev>
In-Reply-To: <276106.rc1435307281@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev> <276106.rc1435307281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#discussion_r1435344399
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1200,33 +1152,108 @@ in
> [...]
> +        example = literalExpression ''
> +          {
> +            authfile = "/etc/u2f_keys";
> +            authpending_file = "";
> +            userpresence = 0;
> +            pinverification = 1;
> +          }
>          '';

Aha, thanks. Not super familiar with nixpkgs yet, I just copied this from elsewhere.
