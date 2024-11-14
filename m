From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vinput: init at 0.6.2
Date: Thu, 14 Nov 2024 18:05:51 +0000
Message-ID: <355754.rc1842678115@nixpkgs.nixlore.dev>
In-Reply-To: <355754.rc1842465067@nixpkgs.nixlore.dev>
References: <355754@nixpkgs.nixlore.dev> <355754.rc1842465067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355754#discussion_r1842678115
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vinput/default.nix b/pkgs/development/python-modules/vinput/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  pythonImports = [

Yes, it now fails cause it can't fetch the dll even from the hardcoded path, might have to mark this as a draft pr till I fully fix that issue
