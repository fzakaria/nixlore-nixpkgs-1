From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Vim sqlite-lua] Insert of sqlite binary is not a string
Date: Sun, 27 Oct 2024 22:03:00 +0000
Message-ID: <351754.c2440190465@nixpkgs.nixlore.dev>
In-Reply-To: <351754@nixpkgs.nixlore.dev>
References: <351754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351754#issuecomment-2440190465
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I came across this being broken during a nixvim tests, too... just forgot to come back to it. https://github.com/nix-community/nixvim/blob/a20fbbc4b9665ec215e7bea061a1d64f6fd652ce/tests/test-sources/plugins/by-name/yanky/default.nix#L63-L65 Looks like it fixes that test when I point at the PR branch. Thank you very much for identifying the issue!
