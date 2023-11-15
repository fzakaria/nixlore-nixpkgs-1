From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leftwm: 0.4.2 -> 0.5.1
Date: Wed, 15 Nov 2023 21:23:17 +0000
Message-ID: <267667.c1813280590@nixpkgs.nixlore.dev>
In-Reply-To: <267667@nixpkgs.nixlore.dev>
References: <267667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267667#issuecomment-1813280590
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for being so quick. I was also preparing a PR as I wanted to add myself as a package maintainer, if you like you could add me (using `vuimuich`).
Also I thought of changing `sha256` to `hash` and `cargoSha256` to `cargoHash` as this seems to be the preferred way, when the hash string is in form of `sha256-..` and I wanted to install the man page that can be found in `leftwm/doc/leftwm.1` but for some reason I got eval issues in local builds and hadn't yet time to sort things out.
And lastly, the formatting of the deps is preferred as
```nix
#note 'stdenv' was removed for being unused
{ lib
, fetchFromGitHub
, rustPlatform
, libX11
, libXinerama
}:
```
