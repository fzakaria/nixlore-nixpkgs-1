From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filterpath: init at 1.0.1
Date: Fri, 17 May 2024 19:18:30 +0000
Message-ID: <311898.rc1605450781@nixpkgs.nixlore.dev>
In-Reply-To: <311898.rc1605315263@nixpkgs.nixlore.dev>
References: <311898@nixpkgs.nixlore.dev> <311898.rc1605315263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311898#discussion_r1605450781
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "filterpath";
> +    rev = finalAttrs.version;
> +    hash = "sha256-vagIImWQQRigMYW12lw+Eg37JJ2yO/V5jq4wD3q4yy8=";
> +  };
> +
> +  makeFlags = [
> +    "CC=${stdenv.cc}/bin/cc"
> +    "PREFIX=${placeholder "out"}/bin"

yes, `PREFIX` is set to `PREFIX ?= /usr/bin`
