From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 08:45:35 +0000
Message-ID: <319053.rc1637831408@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1637812152@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1637812152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637831408
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "RapidAI";
> +    repo = "RapidOCR";
> +    rev = "v${version}";
> +    hash = "sha256-8h4DFhnI9imr+bYQZdlrl8UKUdpwnGK+SGxLXSMmcag=";
> +  };
> +
> +  models = fetchgit {

Turns out yes, we can get away with this. No need to clone a huge Git LFS repo
