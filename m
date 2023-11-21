From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk: init at 3.0.0
Date: Tue, 21 Nov 2023 16:33:58 +0000
Message-ID: <268128.rc1400869224@nixpkgs.nixlore.dev>
In-Reply-To: <268128.rc1400823102@nixpkgs.nixlore.dev>
References: <268128@nixpkgs.nixlore.dev> <268128.rc1400823102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268128#discussion_r1400869224
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdk/package.nix b/pkgs/by-name/pd/pdk/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, bundlerApp, bundlerUpdateScript, makeWrapper, gnumake }:

Fuxed.
