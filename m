From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 10:35:17 +0000
Message-ID: <406725.rc2086493922@nixpkgs.nixlore.dev>
In-Reply-To: <406725.r2836181762@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.r2836181762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2086493922
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,112 @@
> +{

Why 2 derivations in here? I think everything can be done within a single one.
