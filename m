From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] Backport Linux 6.13 module fixes, set `latest` back to 6.13
Date: Sun, 26 Jan 2025 22:09:53 +0000
Message-ID: <376651.c2614610742@nixpkgs.nixlore.dev>
In-Reply-To: <376651@nixpkgs.nixlore.dev>
References: <376651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376651#issuecomment-2614610742
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh this isn't part of nixpkgs, right? You'll need to replace `kernell.makeFlags` with `kernel.moduleMakeFlags`.
