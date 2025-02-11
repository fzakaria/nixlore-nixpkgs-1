From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domino-chain: init at 1.1
Date: Tue, 11 Feb 2025 21:39:01 +0000
Message-ID: <315862.rc1951646642@nixpkgs.nixlore.dev>
In-Reply-To: <315862.patch.383adab9e0e6@nixpkgs.nixlore.dev>
References: <315862@nixpkgs.nixlore.dev> <315862.patch.383adab9e0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315862#discussion_r1951646642
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/domino-chain/package.nix b/pkgs/by-name/do/domino-chain/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "domino-chain";
> +  version = "1.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "domino-chain";
> +    repo = "domino-chain.gitlab.io";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
