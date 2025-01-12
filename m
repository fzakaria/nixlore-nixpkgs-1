From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dist: 0.23.0 -> 0.27.1
Date: Sun, 12 Jan 2025 15:48:53 +0000
Message-ID: <371886.c2585786385@nixpkgs.nixlore.dev>
In-Reply-To: <371886@nixpkgs.nixlore.dev>
References: <371886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371886#issuecomment-2585786385
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary seems to have been renamed to just `dist` somewhere between 0.23 and 0.27, `meta.mainProgram` needs to be adjusted for that to unbreak `nix run nixpkgs#cargo-dist`.
