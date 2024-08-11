From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/licenses: some corrections
Date: Sun, 11 Aug 2024 14:49:26 +0000
Message-ID: <333915.rc1713002089@nixpkgs.nixlore.dev>
In-Reply-To: <333915.patch.fddb874f91c2@nixpkgs.nixlore.dev>
References: <333915@nixpkgs.nixlore.dev> <333915.patch.fddb874f91c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333915#discussion_r1713002089
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -878,6 +872,11 @@ lib.mapAttrs mkLicense ({
>      fullName = "feh License";
>    };
>  
> +  mit-modern = { # Also known as Zsh license

Shall we just nixfmt the block?
