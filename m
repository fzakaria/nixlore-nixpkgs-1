From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3{9,10}: build python3{9,10}-doc error
Date: Mon, 10 Feb 2025 19:18:54 +0000
Message-ID: <380291.c2649009716@nixpkgs.nixlore.dev>
In-Reply-To: <380291@nixpkgs.nixlore.dev>
References: <380291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380291#issuecomment-2649009716
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah if I add an overlay of `python310` at the commit before that big `python-updated` PR it builds successfully. So 94687838f8e17c8cbb5e79c3572b1ca15e8ec63e fails and d57b75b995b9ef23ad4be2b84092b588e5fd9043 is good.

@andrew-isakov `nix build .#python310.doc` would be run from `nixpkgs` (this repo) root.
