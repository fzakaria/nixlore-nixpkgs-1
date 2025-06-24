From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdx-unlimiter: init at 2.13.17
Date: Tue, 24 Jun 2025 05:53:16 +0000
Message-ID: <419326.rc2163019542@nixpkgs.nixlore.dev>
In-Reply-To: <419326.patch.1c5a4b57aa45@nixpkgs.nixlore.dev>
References: <419326@nixpkgs.nixlore.dev> <419326.patch.1c5a4b57aa45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419326#discussion_r2163019542
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdx-unlimiter/package.nix b/pkgs/by-name/pd/pdx-unlimiter/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pdx-unlimiter";
> +  version = "2.13.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "crschnick";
> +    repo = "pdx_unlimiter";
> +    rev = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
New attr + unnecessary interpolation
