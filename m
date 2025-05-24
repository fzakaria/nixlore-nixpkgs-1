From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion-qt5: remove
Date: Sat, 24 May 2025 13:59:14 +0000
Message-ID: <410503.rc2105830905@nixpkgs.nixlore.dev>
In-Reply-To: <410503.rc2105811123@nixpkgs.nixlore.dev>
References: <410503@nixpkgs.nixlore.dev> <410503.rc2105811123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410503#discussion_r2105830905
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1932,9 +1932,7 @@ with pkgs;
>      charles5
>      ;
>  
> -  quaternion-qt5 =

@Aleksanaa Thanks for the review :)

I've amended the commit with a new line in `pkgs/top-level/aliases.nix`. Is it correct like this?
