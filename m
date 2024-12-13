From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycdc: init at 0-unstable-2024-10-13
Date: Fri, 13 Dec 2024 17:44:31 +0000
Message-ID: <364760.rc1884281730@nixpkgs.nixlore.dev>
In-Reply-To: <364760.rc1883350781@nixpkgs.nixlore.dev>
References: <364760@nixpkgs.nixlore.dev> <364760.rc1883350781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364760#discussion_r1884281730
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pycdc/package.nix b/pkgs/by-name/py/pycdc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "pycdc";
> +    rev = "5e1c4037a96b966e4e6728c55b2d7ee8076a13c3";
> +    hash = "sha256-c/mfM2I8Rw136aQ3IAQOkkrOEtZ5LC/xKuWXzCItW2w=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {

Thanks, I was not aware of this undertaking. I see that programs I packaged before still use that syntax, but I understand it's an antipattern now.
