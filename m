From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Tue, 16 Jan 2024 12:48:46 +0000
Message-ID: <281320.rc1453382453@nixpkgs.nixlore.dev>
In-Reply-To: <281320.r1823254597@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.r1823254597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1453382453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dpp/default.nix b/pkgs/development/libraries/dpp/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "dpp";
> +  version = "10.0.29";
> +
> +  src = fetchFromGitHub {
> +    owner = "brainboxdotcc";
> +    repo = "DPP";
> +    rev = "v${version}";
> +    sha256 = "BJMg3MLSfb9x/2lPHITeI3SWwW1OZVUUMVltTWUcw9I=";

```suggestion
    hash = "sha256-BJMg3MLSfb9x/2lPHITeI3SWwW1OZVUUMVltTWUcw9I=";
```
please don't strip sri hashes
