From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] attract-mode: 2.6.2 -> 2.7.0-unstable-2024-08-02
Date: Sat, 03 Aug 2024 18:03:19 +0000
Message-ID: <331636.rc1702855342@nixpkgs.nixlore.dev>
In-Reply-To: <331636.rc1702854712@nixpkgs.nixlore.dev>
References: <331636@nixpkgs.nixlore.dev> <331636.rc1702854712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331636#discussion_r1702855342
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attract-mode/package.nix b/pkgs/by-name/at/attract-mode/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "attract-mode";
> +  version = "2.7.0-unstable-2024-08-02";
> +
> +  src = fetchFromGitHub {
> +    owner = "mickelson";
> +    repo = "attract";
> +    rev = "6ed3a1e32a519608c0b495295cc4c18ceea6b461";
> +    hash = "";

Uhh sorry I feel like I’ve been at the bottom of an abandoned mineshaft for a year after https://github.com/NixOS/nixpkgs/pull/332035 and apparently I’m frazzled 🫠

Fixed!
