From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems/architectures: Correct and supplement x86-64 inferiors
Date: Wed, 02 Apr 2025 12:04:44 +0000
Message-ID: <348237.rc2024685966@nixpkgs.nixlore.dev>
In-Reply-To: <348237.patch.0c2aebdadbd0@nixpkgs.nixlore.dev>
References: <348237@nixpkgs.nixlore.dev> <348237.patch.0c2aebdadbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348237#discussion_r2024685966
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -387,12 +387,12 @@ rec {
>  
>      # x86_64 AMD
>      # TODO: fill this (need testing)

Can this line be removed then?
