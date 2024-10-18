From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eternallands: init at 1.9.6.1-unstable-2024-07-31; cal3d: init at 0.120
Date: Fri, 18 Oct 2024 12:20:17 +0000
Message-ID: <342637.rc1806403441@nixpkgs.nixlore.dev>
In-Reply-To: <342637.rc1806300382@nixpkgs.nixlore.dev>
References: <342637@nixpkgs.nixlore.dev> <342637.rc1806300382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342637#discussion_r1806403441
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eternallands/package.nix b/pkgs/by-name/et/eternallands/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +      }
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.eternal-lands.com";
> +    description = "Free 3D fantasy MMORPG";
> +    # https://github.com/raduprv/Eternal-Lands/blob/master/eternal_lands_license.txt
> +    license = lib.licenses.free; # TODO: fix license (probably unfree)

Yes, it is unfree, however I set it to free because I wanted to see whether the CI passes on other systems.
I still haven't got around to asking for permission.
