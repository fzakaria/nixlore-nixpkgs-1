From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Tue, 21 Jan 2025 12:38:11 +0000
Message-ID: <355629.rc1923655434@nixpkgs.nixlore.dev>
In-Reply-To: <355629.patch.795ac5db6f4e@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev> <355629.patch.795ac5db6f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#discussion_r1923655434
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gz-msgs/generic.nix b/pkgs/development/libraries/gz-msgs/generic.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gz-msgs";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-msgs";
> +    rev = "refs/tags/${

```suggestion
    tag = "${
```
