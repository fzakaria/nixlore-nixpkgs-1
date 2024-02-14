From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvs: 2.2.0 -> 2.3.0
Date: Wed, 14 Feb 2024 01:07:30 +0000
Message-ID: <288492.rc1488772218@nixpkgs.nixlore.dev>
In-Reply-To: <288492.patch.553fbac7328a@nixpkgs.nixlore.dev>
References: <288492@nixpkgs.nixlore.dev> <288492.patch.553fbac7328a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288492#discussion_r1488772218
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
> @@ -26,14 +27,14 @@ let
> [...]
>    pname = "openmvs";
>  
>    src = fetchFromGitHub {
>      owner = "cdcseacave";
>      repo = "openmvs";
>      rev = "v${version}";
> -    sha256 = "sha256-j/tGkR73skZiU+bP4j6aZ5CxkbIcHtqKcaUTgNvj0C8=";
> +    sha256 = "sha256-+0rz1O7pf9dUyfK0ESW4DFzrpBgDKZxQ/mmHoh8mh+0=";

```suggestion
    hash = "sha256-+0rz1O7pf9dUyfK0ESW4DFzrpBgDKZxQ/mmHoh8mh+0=";
```
