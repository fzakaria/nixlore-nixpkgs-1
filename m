From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use hash instead of sha256 attribute for fetchHex and buildHex
Date: Sat, 15 Mar 2025 19:06:42 +0000
Message-ID: <389523.c2726940991@nixpkgs.nixlore.dev>
In-Reply-To: <389523@nixpkgs.nixlore.dev>
References: <389523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389523#issuecomment-2726940991
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens What are your thoughts on the latest changes to `fetchHex` and `buildHex`? Would these allow backwards compatibility for "3rd party" 2nix generators?
