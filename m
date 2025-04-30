From: "asauzeau" <asauzeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fleet: 4.67.1 -> 4.67.2, fleetctl: 4.67.1 -> 4.67.2 and keep in sync with fleet
Date: Wed, 30 Apr 2025 19:04:26 +0000
Message-ID: <402876.rc2069288866@nixpkgs.nixlore.dev>
In-Reply-To: <402876.patch.4d3c001e7f99@nixpkgs.nixlore.dev>
References: <402876@nixpkgs.nixlore.dev> <402876.patch.4d3c001e7f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402876#discussion_r2069288866
X-GitHub-Login: asauzeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
> @@ -3,21 +3,20 @@
>    stdenv,

I think that stdenv is not used. I added it unintentionally in my init PR.
