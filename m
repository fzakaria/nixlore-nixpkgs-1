From: "bchmnn" <bchmnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isisdl: init at 1.3.20
Date: Mon, 20 May 2024 11:34:38 +0000
Message-ID: <312629.rc1606659778@nixpkgs.nixlore.dev>
In-Reply-To: <312629.rc1605911966@nixpkgs.nixlore.dev>
References: <312629@nixpkgs.nixlore.dev> <312629.rc1605911966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312629#discussion_r1606659778
X-GitHub-Login: bchmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "1.3.20";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-s0vGCJVSa6hf6/sIhzmaxpziP4izoRwcZfxvm//5inY=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

I can confirm. This works! Thank you!
I've applied and pushed the changes. :)
