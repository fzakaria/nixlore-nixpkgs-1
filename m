From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-{cli,browser,server}: init at 0.40.0
Date: Sun, 11 May 2025 22:00:26 +0000
Message-ID: <402598.rc2083631356@nixpkgs.nixlore.dev>
In-Reply-To: <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev> <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598#discussion_r2083631356
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atomic-browser/package.nix b/pkgs/by-name/at/atomic-browser/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "atomic-browser";
> +  version = "0.40.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "atomicdata-dev";
> +    repo = "atomic-server";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
