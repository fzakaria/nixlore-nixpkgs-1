From: "cbat98" <cbat98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.8.1
Date: Sat, 23 Nov 2024 07:40:07 +0000
Message-ID: <358215.c2495385362@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215#issuecomment-2495385362
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 4 packages that fail to build with nixpkgs-review also seem to fail to build on `master` using `nix-build -A super-slicer`. Therefore I believe fixing this falls out of scope of this PR.
