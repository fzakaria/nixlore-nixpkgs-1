From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Thu, 30 May 2024 20:43:25 +0000
Message-ID: <315196.rc1621408177@nixpkgs.nixlore.dev>
In-Reply-To: <315196.patch.71ecb99a5a44@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev> <315196.patch.71ecb99a5a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#discussion_r1621408177
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "supergfxctl-plasmoid";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "jhyub";
> +    repo = pname;
> +    rev = "v2.0.0";

```suggestion
    rev = "refs/tags/v${version}";
```
