From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Tue, 21 Jan 2025 21:53:49 +0000
Message-ID: <355629.rc1924411358@nixpkgs.nixlore.dev>
In-Reply-To: <355629.rc1923653679@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev> <355629.rc1923653679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#discussion_r1924411358
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gz-common/generic.nix b/pkgs/development/libraries/gz-common/generic.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    gz-math
> +    gz-utils
> +    tinyxml-2
> +    gts
> +    freeimage # >:(

Too many failing CI checks for me to consider that yet
