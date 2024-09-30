From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.fish-you-should-use: init at 0-unstable-2022-02-13
Date: Mon, 30 Sep 2024 14:21:03 +0000
Message-ID: <318939.rc1781230223@nixpkgs.nixlore.dev>
In-Reply-To: <318939.patch.3b957cfd41cb@nixpkgs.nixlore.dev>
References: <318939@nixpkgs.nixlore.dev> <318939.patch.3b957cfd41cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318939#discussion_r1781230223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fish-you-should-use.nix b/pkgs/shells/fish/plugins/fish-you-should-use.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "fish-you-should-use";
> +  version = "0-unstable-2022-02-13";
> +
> +  src = fetchFromGitHub {
> +    owner = "paysonwallach";
> +    repo = "fish-you-should-use";
> +    rev = "a332823512c0b51e71516ebb8341db0528c87926";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

```suggestion
    hash = "sha256-MmGDFTgxEFgHdX95OjH3jKsVG1hdwo6bRht+Lvvqe5Y=";
```
