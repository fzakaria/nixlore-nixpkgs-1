From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opam
Date: Fri, 26 Apr 2024 10:41:28 +0000
Message-ID: <306908.c2079137797@nixpkgs.nixlore.dev>
In-Reply-To: <306908@nixpkgs.nixlore.dev>
References: <306908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306908#issuecomment-2079137797
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same issue that occurred between December 5 and 17 last year on master, which has been since fixed, see https://hydra.nixos.org/job/nixpkgs/trunk/opam.aarch64-darwin/all. I suspect it could be a problem with outdated flake inputs.
