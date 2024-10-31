From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uesave: init at 0.5.0
Date: Thu, 31 Oct 2024 13:41:22 +0000
Message-ID: <312965.rc1824484363@nixpkgs.nixlore.dev>
In-Reply-To: <312965.patch.c42f38cf542b@nixpkgs.nixlore.dev>
References: <312965@nixpkgs.nixlore.dev> <312965.patch.c42f38cf542b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312965#discussion_r1824484363
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/uesave/package.nix b/pkgs/by-name/ue/uesave/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "uesave";
> +  version = "0.3.0";
> +  src = fetchFromGitHub {
> +    owner = "trumank";
> +    repo = "uesave-rs";
> +    rev = "v${version}";
> +    fetchSubmodules = false;

```suggestion
```
This is the default
