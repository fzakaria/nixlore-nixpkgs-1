From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: warp-terminal
Date: Wed, 13 Mar 2024 18:55:10 +0000
Message-ID: <295553.c1995388041@nixpkgs.nixlore.dev>
In-Reply-To: <295553@nixpkgs.nixlore.dev>
References: <295553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295553#issuecomment-1995388041
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because your flake is most likely importing `unstable`, which is a few commits behind the master branch. That said, there still shouldn't be a hash mismatch. Can you dig through your `flake.lock` and tell me what commit your unstable branch is on?
