From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Sun, 01 Jun 2025 07:16:39 +0000
Message-ID: <409851.rc2118821139@nixpkgs.nixlore.dev>
In-Reply-To: <409851.patch.124de9e4c161@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.patch.124de9e4c161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2118821139
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8227,6 +8227,43 @@ with pkgs;
>      else
>        null;
>  
> +  # We can choose:

Comment looks potentially incomplete? Or at least I don't understand what it is trying to convey beyond the rest of the code.
