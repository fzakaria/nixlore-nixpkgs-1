From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bstone: init at 1.2.12
Date: Fri, 05 Apr 2024 17:43:34 +0000
Message-ID: <301881.rc1554050808@nixpkgs.nixlore.dev>
In-Reply-To: <301881.rc1554002143@nixpkgs.nixlore.dev>
References: <301881@nixpkgs.nixlore.dev> <301881.rc1554002143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301881#discussion_r1554050808
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = "bstone";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-wtW595cSoVTZaVykxOkJViNs3OmuIch9nA5s1SqwbJo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gcc12

That was it. You are correct! I've made the changes now.

> Alternatively, you could also entirely substitute `stdenv` with `gcc12Stdenv`

I'm not a stickler for style too much; do you know which would be preferred?

Edit: Fixed!
