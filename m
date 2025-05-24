From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-realname-diff: init at 0.4.0
Date: Sat, 24 May 2025 22:46:47 +0000
Message-ID: <409709.rc2105996383@nixpkgs.nixlore.dev>
In-Reply-To: <409709.patch.e84ffe5654a4@nixpkgs.nixlore.dev>
References: <409709@nixpkgs.nixlore.dev> <409709.patch.e84ffe5654a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409709#discussion_r2105996383
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-realname-diff/package.nix b/pkgs/by-name/ku/kubectl-realname-diff/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "kubectl-realname-diff";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hhiroshell";
> +    repo = "kubectl-realname-diff";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-Ej0O5tcHdXHzDSf6aHLgyeYGRv5RbXJMZcyHDyRjLV4=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-Ej0O5tcHdXHzDSf6aHLgyeYGRv5RbXJMZcyHDyRjLV4=";
```
