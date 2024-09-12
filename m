From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace `stdenv.is` with `stdenv.hostPlatform.is`
Date: Thu, 12 Sep 2024 16:14:36 +0000
Message-ID: <341407.c2346719600@nixpkgs.nixlore.dev>
In-Reply-To: <341407@nixpkgs.nixlore.dev>
References: <341407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341407#issuecomment-2346719600
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will fix editorconfig files in a separate PR

```
$ fd --type f "\.nix" | nix-shell -p editorconfig-checker --run 'xargs -r editorconfig-checker -disable-indent-size'
pkgs/data/icons/apple-cursor/default.nix:
	34: Trailing whitespace

1 errors found
pkgs/applications/science/math/sage/dist-tests.nix:
	10: Wrong indent style found (tabs instead of spaces)
	11: Wrong indent style found (tabs instead of spaces)
	12: Wrong indent style found (tabs instead of spaces)
	13: Wrong indent style found (tabs instead of spaces)
pkgs/build-support/rust/build-rust-crate/log.nix:
	52: Wrong indent style found (tabs instead of spaces)
	55: Wrong indent style found (tabs instead of spaces)
	56: Wrong indent style found (tabs instead of spaces)

7 errors found
pkgs/build-support/dotnet/dotnetenv/build-solution.nix:
	36: Wrong indent style found (tabs instead of spaces)
	37: Wrong indent style found (tabs instead of spaces)
	38: Wrong indent style found (tabs instead of spaces)
	39: Wrong indent style found (tabs instead of spaces)
	40: Wrong indent style found (tabs instead of spaces)
	41: Wrong indent style found (tabs instead of spaces)
	43: Wrong indent style found (tabs instead of spaces)
	44: Wrong indent style found (tabs instead of spaces)
	45: Wrong indent style found (tabs instead of spaces)
	50: Wrong indent style found (tabs instead of spaces)
	51: Wrong indent style found (tabs instead of spaces)
	53: Wrong indent style found (tabs instead of spaces)
	54: Wrong indent style found (tabs instead of spaces)
	55: Wrong indent style found (tabs instead of spaces)
	56: Wrong indent style found (tabs instead of spaces)
	57: Wrong indent style found (tabs instead of spaces)
	58: Wrong indent style found (tabs instead of spaces)
	60: Wrong indent style found (tabs instead of spaces)
	67: Wrong indent style found (tabs instead of spaces)
	68: Wrong indent style found (tabs instead of spaces)
pkgs/build-support/dotnet/dotnetenv/wrapper.nix:
	33: Wrong indent style found (tabs instead of spaces)
	34: Wrong indent style found (tabs instead of spaces)
	35: Wrong indent style found (tabs instead of spaces)
	36: Wrong indent style found (tabs instead of spaces)
	37: Wrong indent style found (tabs instead of spaces)
	38: Wrong indent style found (tabs instead of spaces)
	40: Wrong indent style found (tabs instead of spaces)
	41: Wrong indent style found (tabs instead of spaces)
	42: Wrong indent style found (tabs instead of spaces)
	51: Wrong indent style found (tabs instead of spaces)
	60: Wrong indent style found (tabs instead of spaces)
	61: Wrong indent style found (tabs instead of spaces)

32 errors found
```
