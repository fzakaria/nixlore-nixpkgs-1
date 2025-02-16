From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sun, 16 Feb 2025 01:00:02 +0000
Message-ID: <360151.c2661172472@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2661172472
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me try to fix that. I think it may be possible with mkrepo.rb to default the archs to something reasonable if they're missing based on the host OS, since there are no aarch64-linux or x86_64-darwin for the newer packages, and the older ones explicitly have it provided.
