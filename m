From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] go_1_21/buildGo121Module: remove
Date: Tue, 01 Oct 2024 09:21:17 +0000
Message-ID: <344622.rc1782433653@nixpkgs.nixlore.dev>
In-Reply-To: <344622.patch.6e839b8f99ac@nixpkgs.nixlore.dev>
References: <344622@nixpkgs.nixlore.dev> <344622.patch.6e839b8f99ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344622#discussion_r1782433653
X-GitHub-Login: zowoq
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

This patch file can be removed.
