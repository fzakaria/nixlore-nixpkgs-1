From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpm-aider: init at 1.2.0
Date: Sat, 05 Jul 2025 21:17:57 +0000
Message-ID: <422791.rc2187745688@nixpkgs.nixlore.dev>
In-Reply-To: <422791.patch.d58c4d27d2aa@nixpkgs.nixlore.dev>
References: <422791@nixpkgs.nixlore.dev> <422791.patch.d58c4d27d2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422791#discussion_r2187745688
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpm-aider/package.nix b/pkgs/by-name/mc/mcpm-aider/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "mcpm-aider";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "lutzleonhardt";
> +    repo = "mcpm-aider";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
