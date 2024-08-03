From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-pre-gyp: init at 1.0.11
Date: Sat, 03 Aug 2024 01:21:09 +0000
Message-ID: <330940.rc1702426417@nixpkgs.nixlore.dev>
In-Reply-To: <330940.patch.17cc69fdd621@nixpkgs.nixlore.dev>
References: <330940@nixpkgs.nixlore.dev> <330940.patch.17cc69fdd621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330940#discussion_r1702426417
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-pre-gyp/package.nix b/pkgs/by-name/no/node-pre-gyp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "node-pre-gyp";
> +  version = "1.0.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "mapbox";
> +    repo = "node-pre-gyp";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
