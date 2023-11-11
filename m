From: "skovati" <skovati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Sat, 11 Nov 2023 16:23:20 +0000
Message-ID: <266592.rc1390249590@nixpkgs.nixlore.dev>
In-Reply-To: <266592.rc1388939630@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev> <266592.rc1388939630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#discussion_r1390249590
X-GitHub-Login: skovati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34533,6 +34533,8 @@ with pkgs;
>  
>    osmo = callPackage ../applications/office/osmo { };
>  
> +  osmo-rtl-sdr = callPackage ../applications/radio/osmo-rtl-sdr { };

Good call, I've moved this new package.
