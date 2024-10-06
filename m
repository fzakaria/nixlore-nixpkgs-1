From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctune: init at 1.3.2
Date: Sun, 06 Oct 2024 20:50:07 +0000
Message-ID: <346944.rc1789246698@nixpkgs.nixlore.dev>
In-Reply-To: <346944.patch.dbd67057425c@nixpkgs.nixlore.dev>
References: <346944@nixpkgs.nixlore.dev> <346944.patch.dbd67057425c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346944#discussion_r1789246698
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctune/package.nix b/pkgs/by-name/ct/ctune/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ctune";
> +  version = "1.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "An7ar35";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
