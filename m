From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Thu, 05 Nov 2026 20:53:18 +0000
Message-ID: <394610.c6669146668@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-6669146668
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For enabling it, the easiest place would probably be here
https://github.com/NixOS/nixpkgs/blob/7a94a25ea2c8e70c8d7af7311e359b2877c78751/pkgs/stdenv/generic/make-derivation.nix#L545
