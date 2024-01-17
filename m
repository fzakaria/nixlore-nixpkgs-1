From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 04:18:45 +0000
Message-ID: <281320.rc1454543511@nixpkgs.nixlore.dev>
In-Reply-To: <281320.patch.57db427b6d89@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.patch.57db427b6d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1454543511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "DPP";
> +    rev = "v${version}";
> +    hash = "sha256-BJMg3MLSfb9x/2lPHITeI3SWwW1OZVUUMVltTWUcw9I=";
> +  };
> +
> +  nativeBuildInputs =  [
> +    cmake
> +    libopus

```suggestion
```
