From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartcat: init at 1.3.0
Date: Wed, 19 Jun 2024 22:30:27 +0000
Message-ID: <320821.rc1646730398@nixpkgs.nixlore.dev>
In-Reply-To: <320821.patch.97151c421304@nixpkgs.nixlore.dev>
References: <320821@nixpkgs.nixlore.dev> <320821.patch.97151c421304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320821#discussion_r1646730398
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "smartcat";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "efugier";
> +    repo = "smartcat";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "refs/tags/${version}";
```

the release was titled v1.3.0, but the tag is actually 1.3.0, oops
