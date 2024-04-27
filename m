From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acorn: remove
Date: Sat, 27 Apr 2024 16:12:41 +0000
Message-ID: <307222.rc1581853109@nixpkgs.nixlore.dev>
In-Reply-To: <307222.patch.7dc4349dce11@nixpkgs.nixlore.dev>
References: <307222@nixpkgs.nixlore.dev> <307222.patch.7dc4349dce11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307222#discussion_r1581853109
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -58,6 +58,7 @@ mapAliases ({
>  
>    AusweisApp2 = ausweisapp; # Added 2023-11-08
>    a4term = a4; # Added 2023-10-06
> +  acorn = throw "acorn has been removed as the upstream prject was archived"; # Added 2024-04-27

(Typo in "prject".)
