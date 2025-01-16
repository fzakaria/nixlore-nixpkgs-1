From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: fix cross-compilation
Date: Thu, 16 Jan 2025 00:07:54 +0000
Message-ID: <374150.c2594184130@nixpkgs.nixlore.dev>
In-Reply-To: <374150@nixpkgs.nixlore.dev>
References: <374150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374150#issuecomment-2594184130
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, `nix build '.#pkgsCross.aarch64-multiplatform.tdlib'` works for me. Are you sure you are running it on the PR, not the previous version?
