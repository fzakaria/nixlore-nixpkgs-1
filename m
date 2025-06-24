From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_2021: 2021.13.0 -> 2021.12.0
Date: Tue, 24 Jun 2025 04:50:33 +0000
Message-ID: <418720.c2998797376@nixpkgs.nixlore.dev>
In-Reply-To: <418720@nixpkgs.nixlore.dev>
References: <418720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418720#issuecomment-2998797376
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Prince213 Did this work for you? I'm still getting the same build error that you were in your issue.

Yeah it's working on https://github.com/NixOS/nixpkgs/commit/96f9a7e1ea8115904a9152843f8186cc456ede60 (current `master`) with `nix build -L .#nix` on aarch64-darwin.

Please open another issue for discussion.
