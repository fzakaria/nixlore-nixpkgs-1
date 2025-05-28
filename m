From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: fix eval
Date: Wed, 28 May 2025 07:06:46 +0000
Message-ID: <411634.rc2111099043@nixpkgs.nixlore.dev>
In-Reply-To: <411634.rc2111087299@nixpkgs.nixlore.dev>
References: <411634@nixpkgs.nixlore.dev> <411634.rc2111087299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411634#discussion_r2111099043
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
> @@ -62,7 +59,7 @@ in
>  
>        services.discourse = {
>          enable = true;
> -        inherit admin package;

Okay then I'll fix this.
