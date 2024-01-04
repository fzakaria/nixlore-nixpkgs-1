From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Thu, 04 Jan 2024 10:44:52 +0000
Message-ID: <278412.rc1441597881@nixpkgs.nixlore.dev>
In-Reply-To: <278412.r1803911006@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.r1803911006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1441597881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/brainflow/default.nix b/pkgs/development/libraries/brainflow/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "brainflow";
> +  version = "5.10.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "brainflow-dev";
> +    repo = "brainflow";
> +    rev = "${version}";
> +    sha256 = "sha256-8SZDma05imXcCW/NbRjQTkxL9gKSDCQ64yG6E+GhevA=";

```suggestion
    hash = "sha256-8SZDma05imXcCW/NbRjQTkxL9gKSDCQ64yG6E+GhevA=";
```
