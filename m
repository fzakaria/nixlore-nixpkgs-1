From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: fix pypy39 removal
Date: Tue, 07 Jan 2025 20:55:18 +0000
Message-ID: <371901.c2576203233@nixpkgs.nixlore.dev>
In-Reply-To: <371901@nixpkgs.nixlore.dev>
References: <371901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371901#issuecomment-2576203233
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the «aliases» it does want are actually declared in the `all-packages.nix`, and the aliases in `aliases.nix` are end-user-only aliases. So yes, the name is misleading.
