From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.warc3-wet: init at 0.2.3
Date: Sun, 17 Nov 2024 22:02:22 +0000
Message-ID: <273333.rc1845663681@nixpkgs.nixlore.dev>
In-Reply-To: <273333.patch.177603c6e785@nixpkgs.nixlore.dev>
References: <273333@nixpkgs.nixlore.dev> <273333.patch.177603c6e785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273333#discussion_r1845663681
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warc3-wet/default.nix b/pkgs/development/python-modules/warc3-wet/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-1Dck83Ltu8eZC5w4Skk/tggYx8muYp2Owxwpy7zNAbk=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace warc/utils.py \
> +      --replace "from collections import" "from collections.abc import"
> +  '';
> +

Please make sure the tests are run.
