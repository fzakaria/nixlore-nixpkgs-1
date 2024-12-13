From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doom-bcc: 2018-01-04 -> zt-bcc 0.9.0
Date: Fri, 13 Dec 2024 19:16:45 +0000
Message-ID: <332951.rc1884379109@nixpkgs.nixlore.dev>
In-Reply-To: <332951.patch.10d795e7fd0b@nixpkgs.nixlore.dev>
References: <332951@nixpkgs.nixlore.dev> <332951.patch.10d795e7fd0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332951#discussion_r1884379109
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/zdoom/zt-bcc.nix b/pkgs/games/doom-ports/zdoom/zt-bcc.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "zt-bcc";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "zeta-group";
> +    repo = pname;

If, for whatever reason you want to change `pname` to something else... that doesn't mean that the repo suddenly moves, right?

```suggestion
    repo = "zt-bcc";
```
