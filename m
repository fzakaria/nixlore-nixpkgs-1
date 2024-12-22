From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: init at 0.64.0
Date: Sun, 22 Dec 2024 19:02:00 +0000
Message-ID: <359016.rc1895026743@nixpkgs.nixlore.dev>
In-Reply-To: <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
References: <359016@nixpkgs.nixlore.dev> <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359016#discussion_r1895026743
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "typespec";
> +  version = "0.62.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "typespec";
> +    rev = "refs/tags/typespec@${finalAttrs.version}";

```suggestion
    tag = "typespec@${finalAttrs.version}";
```
