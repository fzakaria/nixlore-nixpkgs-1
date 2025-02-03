From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rs-git-fsmonitor: 0.1.3 (deleted) -> 0.2.0
Date: Mon, 03 Feb 2025 17:37:37 +0000
Message-ID: <379131.rc1939780036@nixpkgs.nixlore.dev>
In-Reply-To: <379131.patch.733b91ed5b96@nixpkgs.nixlore.dev>
References: <379131@nixpkgs.nixlore.dev> <379131.patch.733b91ed5b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379131#discussion_r1939780036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rs-git-fsmonitor/package.nix b/pkgs/by-name/rs/rs-git-fsmonitor/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rs-git-fsmonitor";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jgavris";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    repo = "rs-git-fsmonitor";
    tag = "v${version}";
```
