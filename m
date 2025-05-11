From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add home-assistant custom component rct-power
Date: Sun, 11 May 2025 22:43:26 +0000
Message-ID: <405715.rc2083640027@nixpkgs.nixlore.dev>
In-Reply-To: <405715.patch.ad8ef7cf1a69@nixpkgs.nixlore.dev>
References: <405715@nixpkgs.nixlore.dev> <405715.patch.ad8ef7cf1a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405715#discussion_r2083640027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rctclient/default.nix b/pkgs/development/python-modules/rctclient/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "rctclient";
> +  version = "0.0.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "svalouch";
> +    repo = "python-rctclient";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
