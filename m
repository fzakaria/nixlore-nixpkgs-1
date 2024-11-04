From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 8 -> 9
Date: Mon, 04 Nov 2024 21:47:37 +0000
Message-ID: <352922.c2455768208@nixpkgs.nixlore.dev>
In-Reply-To: <352922@nixpkgs.nixlore.dev>
References: <352922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352922#issuecomment-2455768208
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if patching the crate is impossible, it should be possible to wrap fractal with a shell script called `bwrap` and which calls the real bwrap adding --ro-bind /nix /nix
