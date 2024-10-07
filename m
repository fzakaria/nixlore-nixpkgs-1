From: "zimeg" <zimeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Mon, 07 Oct 2024 15:00:24 +0000
Message-ID: <347089.rc1790395925@nixpkgs.nixlore.dev>
In-Reply-To: <347089.r2352214229@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev> <347089.r2352214229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#discussion_r1790395925
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kamp/package.nix b/pkgs/tools/misc/kamp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "kamp";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "vbauerster";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
