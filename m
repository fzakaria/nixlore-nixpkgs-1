From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pacup: 2.0.0 -> 3.3.7
Date: Mon, 23 Dec 2024 16:57:30 +0000
Message-ID: <356527.rc1895954234@nixpkgs.nixlore.dev>
In-Reply-To: <356527@nixpkgs.nixlore.dev>
References: <356527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356527#discussion_r1895954234
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1908,6 +1908,8 @@ with pkgs;
>      beamPackages = beamPackages.extend (self: super: { elixir = elixir_1_17; });
>    };
>  
> +  pacup = perlPackages.pacup;

This should be in pkgs/top-level/aliases.nix

And just use inherit.
