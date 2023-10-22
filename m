From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sun, 22 Oct 2023 08:25:21 +0000
Message-ID: <262469.rc1367861366@nixpkgs.nixlore.dev>
In-Reply-To: <262469.rc1367720019@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev> <262469.rc1367720019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#discussion_r1367861366
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pname = "diffusers";
> +  version = "0.21.4";
> +
> +  disabled = pythonOlder "3.7.0"; # requires python version >=3.7.0
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3fac38833179427f167c675dda71ee7b4f5e627200457a8d527e40cdaf972688";

what is relationship? know i can just rerun it, get error, and change but is it `hash = "sha256-[base64]"`?
