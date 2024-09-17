From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moq-relay: init at v0.6.2
Date: Tue, 17 Sep 2024 19:02:11 +0000
Message-ID: <342442.rc1763751273@nixpkgs.nixlore.dev>
In-Reply-To: <342442.patch.cbcfefb2fe2f@nixpkgs.nixlore.dev>
References: <342442@nixpkgs.nixlore.dev> <342442.patch.cbcfefb2fe2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342442#discussion_r1763751273
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moq-relay/package.nix b/pkgs/by-name/mo/moq-relay/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  cargoHash = "sha256-34bvlV7IJ0bn6Ghr6qH8Yh08xt2v17Mnj2Ej0h1pHM4=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libressl ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
#208242
