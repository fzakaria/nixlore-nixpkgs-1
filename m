From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plumber: init at 2.5.2
Date: Sat, 16 Dec 2023 17:10:11 +0000
Message-ID: <274767.rc1428863856@nixpkgs.nixlore.dev>
In-Reply-To: <274767.patch.a7a2a75f279f@nixpkgs.nixlore.dev>
References: <274767@nixpkgs.nixlore.dev> <274767.patch.a7a2a75f279f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274767#discussion_r1428863856
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plumber/package.nix b/pkgs/by-name/pl/plumber/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "streamdal";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-ftXLipJQjRdOSNO56rIRfAKKU0kHtAK85hgcT3nYOKA=";
> +  };
> +
> +  vendorHash = null;
> +  doCheck = false; # connection tests create a config file in user home directory which fails in the sandbox

DIdn't see a way to skip just a directory of tests.. not sure how frowned upon this is.
