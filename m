From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: allow removing settings
Date: Mon, 27 May 2024 00:50:10 +0000
Message-ID: <314889.rc1615373039@nixpkgs.nixlore.dev>
In-Reply-To: <314889.patch.3fe773a17452@nixpkgs.nixlore.dev>
References: <314889@nixpkgs.nixlore.dev> <314889.patch.3fe773a17452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314889#discussion_r1615373039
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -370,35 +372,35 @@ in
> [...]
> +              type = types.nullOr types.bool;
>                default = true;
>                description = ''
>                  Specifies whether password authentication is allowed.
>                '';
>              };
>              PermitRootLogin = mkOption {
>                default = "prohibit-password";

Can we remove this default, with the same rationale as in https://github.com/NixOS/nixpkgs/pull/314889#discussion_r1615372659 ?
