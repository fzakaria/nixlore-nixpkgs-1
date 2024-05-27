From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: add `security.pam.package` option
Date: Mon, 27 May 2024 23:19:57 +0000
Message-ID: <314791.rc1616429568@nixpkgs.nixlore.dev>
In-Reply-To: <314791.rc1615148889@nixpkgs.nixlore.dev>
References: <314791@nixpkgs.nixlore.dev> <314791.rc1615148889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314791#discussion_r1616429568
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -92,6 +92,7 @@ let
>      }));
>    };
>  
> +  pamPackage = config.security.pam.package;

Hm, I have the opposite feedback: `pamPackage` is better for readability within the module than `package`. This is just a `let` binding, not an option. Either is okay by me for merging.
