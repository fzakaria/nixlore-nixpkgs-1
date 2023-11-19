From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.analytics-python: init at 1.4.0
Date: Sun, 19 Nov 2023 11:04:35 +0000
Message-ID: <267949.rc1398378263@nixpkgs.nixlore.dev>
In-Reply-To: <267949.rc1396582200@nixpkgs.nixlore.dev>
References: <267949@nixpkgs.nixlore.dev> <267949.rc1396582200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267949#discussion_r1398378263
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/analytics-python/default.nix b/pkgs/development/python-modules/analytics-python/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "analytics-python";
> +  version = "1.4.0";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "plFBq25H2zlvW8Vwix25P/mpmILYH+gIIor9Xrtt/l8=";

I just copied the previous hash and put it in hash with "sha256-" - is this okay?
