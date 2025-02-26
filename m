From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 22:30:28 +0000
Message-ID: <384740.rc1972515042@nixpkgs.nixlore.dev>
In-Reply-To: <384740.rc1972245479@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.rc1972245479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1972515042
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    description = "3D room planning software";
> +    longDescription = ''
> +      Room Arranger is 3D room / apartment / floor planner with simple user interface.
> +      Free for 30 days. Updates are free.
> +    '';
> +    homepage = "https://www.roomarranger.com/";
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.linux;

it probably won't, i have no means to test this and also not the intention to do so. will fix this, thx
