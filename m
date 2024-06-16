From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-pgrx
Date: Sun, 16 Jun 2024 15:58:04 +0000
Message-ID: <320131.c2171752071@nixpkgs.nixlore.dev>
In-Reply-To: <320131@nixpkgs.nixlore.dev>
References: <320131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320131#issuecomment-2171752071
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anoadragon453 Can you try my branch in PR https://github.com/NixOS/nixpkgs/pull/320302?
It's based on commit https://github.com/NixOS/nixpkgs/commit/e9ee548d90ff586a6471b4ae80ae9cfcbceb3420, so it should be a drop-in replacement for nixos-unstable.

Let me know on the PR if it works fine with Immich (perhaps backup first, but I don't think it should have problems).
