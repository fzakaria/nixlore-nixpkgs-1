From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Tue, 14 May 2024 11:13:28 +0000
Message-ID: <310701.rc1599839494@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1599351746@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1599351746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1599839494
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwinput/default.nix b/pkgs/development/python-modules/pwinput/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-yhqL0G4ohy11Hb1BMthjcSfCW0COo6NJN3MUpUkUJvM=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  doCheck = false;

That's too long, just "Requires graphical environment to use pyautogui"
