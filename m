From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Sat, 23 Mar 2024 00:08:17 +0000
Message-ID: <298209.rc1536427103@nixpkgs.nixlore.dev>
In-Reply-To: <298209.patch.f387c35f8bc8@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev> <298209.patch.f387c35f8bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#discussion_r1536427103
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix b/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "chirpstack-udp-forwarder";
> +  version = "4.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "chirpstack";
> +    repo = "chirpstack-udp-forwarder";
> +    rev = "81dbf333d7d0fca08e025a2ed801a7592d1cecb8";
> +    sha256 = "sha256-JRwWD5TJCibTNRmn69lBPT+aJ/91y92Y7+hbJKxc3BE=";

use `hash` instead
