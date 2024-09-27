From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages.calligra: 3.2.1 -> 4.0.1
Date: Fri, 27 Sep 2024 19:09:13 +0000
Message-ID: <344930.rc1779046659@nixpkgs.nixlore.dev>
In-Reply-To: <344930.rc1779041369@nixpkgs.nixlore.dev>
References: <344930@nixpkgs.nixlore.dev> <344930.rc1779041369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344930#discussion_r1779046659
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -321,6 +321,8 @@ mapAliases {
>  
>    cq-editor = throw "cq-editor has been removed, as it use a dependency that was disabled since python 3.8 and was last updated in 2021"; # Added 2024-05-13
>  
> +  calligra = kdePackages.calligra; # Added 2024-09-27

*roughly* is putting in a lot of work there, haha! I added it above `callP...`.
