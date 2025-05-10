From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.system-fileio
Date: Sat, 10 May 2025 10:25:03 +0000
Message-ID: <404867.c2868727357@nixpkgs.nixlore.dev>
In-Reply-To: <404867@nixpkgs.nixlore.dev>
References: <404867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404867#issuecomment-2868727357
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. Override in `configuration-darwin.nix` should be good, though it'd be nice if someone could briefly investigate this / file a bug report upstream.
