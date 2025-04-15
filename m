From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper: spurious and repeated `--target` warnings when building packages with ghc on macOS
Date: Tue, 15 Apr 2025 19:38:11 +0000
Message-ID: <389038.c2807289414@nixpkgs.nixlore.dev>
In-Reply-To: <389038@nixpkgs.nixlore.dev>
References: <389038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389038#issuecomment-2807289414
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle We won't really know if this is fixed until #396373 and #393213 land in `nixos-unstable`, so let's keep this open for now.

- https://nixpk.gs/pr-tracker.html?pr=396373 (`cc-wrapper`: heed `NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING`)
- https://nixpk.gs/pr-tracker.html?pr=393213 (lib/systems: use Darwin architecture names for `config` and `uname`)
