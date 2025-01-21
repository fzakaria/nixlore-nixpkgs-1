From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Tue, 21 Jan 2025 12:38:43 +0000
Message-ID: <355629.rc1923656219@nixpkgs.nixlore.dev>
In-Reply-To: <355629.patch.6ba16cd91997@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev> <355629.patch.6ba16cd91997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#discussion_r1923656219
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gz-transport/generic.nix b/pkgs/development/libraries/gz-transport/generic.nix
> @@ -0,0 +1,65 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gz-transport";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-transport";
> +    rev = "refs/tags/${

```suggestion
    tag = "${
```
