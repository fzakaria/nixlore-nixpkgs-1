From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Sat, 01 Jun 2024 04:26:42 +0000
Message-ID: <270372.rc1623143623@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1623093886@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1623093886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1623143623
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/package.nix b/pkgs/by-name/ne/nexus-mods-app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Nexus-Mods";
> +    repo = "NexusMods.App";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-FzQphMhiC1g+6qmk/R1v4rq2ldy35NcaWm0RR1UlwLA=";
> +  };
> +  meta = with lib; {

I agree, and I do that for all of my own code, but I've been told to do the opposite before. And the tracking issue doesn't seem to be resolved in any particular way.
