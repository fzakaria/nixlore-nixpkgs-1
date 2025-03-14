From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Fri, 14 Mar 2025 18:17:53 +0000
Message-ID: <389071.rc1996065269@nixpkgs.nixlore.dev>
In-Reply-To: <389071.patch.d130adb903d1@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.patch.d130adb903d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r1996065269
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bookstack/package.nix b/pkgs/by-name/bo/bookstack/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "bookstack";
> +  version = "25.02";
> +
> +  src = fetchFromGitHub {
> +    owner = "bookstackapp";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-Aj9R9+jXqq2Th76kfED5ZfZaMyFyK6c8r4LwXGMomL0=";

```suggestion
    hash = "sha256-Aj9R9+jXqq2Th76kfED5ZfZaMyFyK6c8r4LwXGMomL0=";
```
