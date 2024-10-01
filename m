From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] go_1_21/buildGo121Module: remove
Date: Tue, 01 Oct 2024 10:51:30 +0000
Message-ID: <344622.rc1782554459@nixpkgs.nixlore.dev>
In-Reply-To: <344622.rc1782433653@nixpkgs.nixlore.dev>
References: <344622@nixpkgs.nixlore.dev> <344622.rc1782433653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344622#discussion_r1782554459
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
> @@ -1,189 +0,0 @@
> [...]
> -    # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
> -    # that run outside a nix server
> -    (substituteAll {
> -      src = ./tzdata-1.19.patch;
> -      inherit tzdata;
> -    })
> -    ./remove-tools-1.11.patch
> -    ./go_no_vendor_checks-1.21.patch

Done. :)
