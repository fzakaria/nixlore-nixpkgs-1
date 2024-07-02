From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Tue, 02 Jul 2024 05:18:03 +0000
Message-ID: <272380.c2201954397@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2201954397
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test this on Darwin later today to see what's wrong with the Ghidra build, it's best to fix these issues in this PR so we can add more info to the docs if necessary (and to avoid unnecessary rebuilds due to setup hook changes later)

I've found an issue regarding some .dylib file not being found for corretto, it could be the same issue Ghidra has
