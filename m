From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 18 Jun 2025 17:37:37 +0000
Message-ID: <388463.rc2155162497@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2151851853@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2151851853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2155162497
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/2_3.nix b/pkgs/by-name/do/dovecot/2_3.nix
> @@ -0,0 +1,24 @@
> +{
> +  callPackage,
> +  fetchpatch,
> +  dovecot_pigeonhole_2_3,
> +  dovecot_exporter_2_3,
> +  dovecot_fts_xapian_2_3,
> +}@args:
> +callPackage ./generic.nix args {

I think I looked at some other package as an example since I'd never chained `callPackage` like this before - so no, no special reason, this is simply a way that worked
