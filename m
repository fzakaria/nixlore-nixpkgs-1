From: "cptpiepmatz" <cptpiepmatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell 0.100.0 -> 0.101.0
Date: Mon, 23 Dec 2024 16:48:37 +0000
Message-ID: <367658.c2560017292@nixpkgs.nixlore.dev>
In-Reply-To: <367658@nixpkgs.nixlore.dev>
References: <367658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367658#issuecomment-2560017292
X-GitHub-Login: cptpiepmatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't have to patch the file in your nix script, my `build.rs` file already does the patch, [see](https://github.com/cptpiepmatz/nu-plugin-highlight/blob/bfde982c7ab4950a0d3f0941b6d3c7f1cb15ab3e/build.rs#L23-L26).
