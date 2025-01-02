From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopengl-accelerate: fix build with numpy 2 and gcc 14
Date: Thu, 02 Jan 2025 17:52:15 +0000
Message-ID: <369043.c2568149604@nixpkgs.nixlore.dev>
In-Reply-To: <369043@nixpkgs.nixlore.dev>
References: <369043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369043#issuecomment-2568149604
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading up on `npy_intp`, the change looks appropriate. Later today, I want to look over what the warnings are about.
