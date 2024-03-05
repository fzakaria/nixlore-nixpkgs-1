From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.baloo: fix systemd unit to actually work
Date: Tue, 05 Mar 2024 08:47:52 +0000
Message-ID: <293431.rc1512374019@nixpkgs.nixlore.dev>
In-Reply-To: <293431.patch.113cc2d08679@nixpkgs.nixlore.dev>
References: <293431@nixpkgs.nixlore.dev> <293431.patch.113cc2d08679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293431#discussion_r1512374019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/baloo/default.nix b/pkgs/kde/frameworks/baloo/default.nix
> @@ -6,5 +6,10 @@
>  mkKdeDerivation {
>    pname = "baloo";
>  
> +  # kde-systemd-start-condition is not part of baloo

Of what is it part then? (Can't check on Mobile)
We should probably hardcode it to that is possible.
