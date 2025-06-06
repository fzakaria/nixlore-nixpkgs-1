From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Fri, 06 Jun 2025 16:40:23 +0000
Message-ID: <414346.rc2132518311@nixpkgs.nixlore.dev>
In-Reply-To: <414346.rc2130622591@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.rc2130622591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2132518311
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14552,6 +14552,8 @@ with pkgs;
>      electron = electron_34;
>    };
>  
> +  wikiman-sources = wikiman.sources;

Yeah I guess I could do that... Or, do it the other way and actually move the bulk of `sources` logic into that file instead
