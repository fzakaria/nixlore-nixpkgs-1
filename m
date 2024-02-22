From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3proxy: init
Date: Thu, 22 Feb 2024 20:16:28 +0000
Message-ID: <267421.rc1499887891@nixpkgs.nixlore.dev>
In-Reply-To: <267421.patch.6add9650436e@nixpkgs.nixlore.dev>
References: <267421@nixpkgs.nixlore.dev> <267421.patch.6add9650436e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267421#discussion_r1499887891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  mvnHash = "sha256-85mE/pZ0DXkzOKvTAqBXGatAt8gc4VPRCxmEyIlyVGI=";
> +
> +  src = fetchFromGitHub {
> +    hash = "sha256-GhZPvo8wlXInHwg8rSmpwMMkZVw5SMpnZyKqFUYLbrE=";
> +
> +    owner = "gaul";
> +    repo = pname;
> +    rev = "${pname}-${version}";

```suggestion
    owner = "gaul";
    repo = pname;
    rev = "s3proxy-${version}";
    hash = "s3proxy-GhZPvo8wlXInHwg8rSmpwMMkZVw5SMpnZyKqFUYLbrE=";
```
