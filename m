From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atar: init at 0.1.25
Date: Sun, 29 Jun 2025 14:45:53 +0000
Message-ID: <420955.rc2173784084@nixpkgs.nixlore.dev>
In-Reply-To: <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev> <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955#discussion_r2173784084
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "atar";
> +  version = "0.1.24";
> +
> +  src = fetchFromGitHub {
> +    owner = "x71c9";
> +    repo = "atar";
> +    rev = "v${version}";
> +    sha256 = "sha256-7lthmxjrkLasYcL4aUBlKiDgzbppbWKHdkbNI3GZygk=";

```suggestion
    hash = "sha256-7lthmxjrkLasYcL4aUBlKiDgzbppbWKHdkbNI3GZygk=";
```
