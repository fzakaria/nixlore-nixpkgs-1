From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dediprog-sf100: init at 1.14.20.x
Date: Mon, 03 Jun 2024 13:02:31 +0000
Message-ID: <316718.rc1624423915@nixpkgs.nixlore.dev>
In-Reply-To: <316718.rc1624362042@nixpkgs.nixlore.dev>
References: <316718@nixpkgs.nixlore.dev> <316718.rc1624362042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316718#discussion_r1624423915
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "DediProgSW";
> +    repo = "SF100Linux";
> +    rev = "V${version}";
> +    hash = "sha256-hQvBZIwaWEC41vj2flaekIUP9Fwtj/JPi3XwRxfUbD0=";
> +  };
> +
> +  buildInputs = [ libusb ];

Sounds good, as libusb1 is the currently used version.
