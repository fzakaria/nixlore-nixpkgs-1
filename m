From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.textual-dev: init at 1.2.1
Date: Thu, 16 Nov 2023 05:04:45 +0000
Message-ID: <267542.rc1395153996@nixpkgs.nixlore.dev>
In-Reply-To: <267542.patch.f6df515b34b2@nixpkgs.nixlore.dev>
References: <267542@nixpkgs.nixlore.dev> <267542.patch.f6df515b34b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267542#discussion_r1395153996
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Textualize";
> +    repo = "textual-dev";
> +    rev = "fb5aa869784895066dbd0ec850d92ac9205cde73";

Looking at [the release date of pypi](https://pypi.org/project/textual-dev/), I think we should adopt this commit.
https://github.com/Textualize/textual-dev/commit/6afa9013a42cb18e9105e49d6a56874097f7c812

Then could you please add a brief comment about why we don't use a tag, and if possible, ask the upstream to add tags?
