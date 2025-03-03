From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: also apply GOTOffsetMap to versions 15 and 16
Date: Mon, 03 Mar 2025 07:12:17 +0000
Message-ID: <384367.r2653235691@nixpkgs.nixlore.dev>
In-Reply-To: <384367@nixpkgs.nixlore.dev>
References: <384367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384367#pullrequestreview-2653235691
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also need to add `(metadata.getVersionFile "llvm/clear-GOTOffsetMap-when-resetting-GOT-section.patch")` to the llvm patches section. search for `llvm/gnu-install-dirs.patch` for an example.
