From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli-tips: init at 0-unstable-2024-11-14
Date: Thu, 14 Nov 2024 21:20:03 +0000
Message-ID: <355870.rc1842901285@nixpkgs.nixlore.dev>
In-Reply-To: <355870.patch.d75835a5d415@nixpkgs.nixlore.dev>
References: <355870@nixpkgs.nixlore.dev> <355870.patch.d75835a5d415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355870#discussion_r1842901285
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "cli-tips";
> +  version = "0-unstable-2024-11-14";
> +
> +  src = fetchFromGitHub {
> +    owner = "cli-stuff";
> +    repo = "cli-tips";
> +    rev = "ebc191a54be7e39accd1948c3de8aded438d0495";
> +    sha256 = "sha256-KELgatdL+2M5ktuAHEljIEJ9wqP578dp5tYWYPpP3bg=";

```suggestion
    hash = "sha256-KELgatdL+2M5ktuAHEljIEJ9wqP578dp5tYWYPpP3bg=";
```
