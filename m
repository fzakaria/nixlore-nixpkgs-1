From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use our own esbuild
Date: Thu, 15 May 2025 08:44:54 +0000
Message-ID: <404977.c2883047722@nixpkgs.nixlore.dev>
In-Reply-To: <404977@nixpkgs.nixlore.dev>
References: <404977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404977#issuecomment-2883047722
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64 - resolved the build issue and runtime working fine. Thanks.

This is probably something that should be fixed upstream (in vite & react-email); esbuild binaries _should_ be pulled in as optdepends in `package-lock.json`, although this can be flakey depending on which npm version was used and from what architecture it was ran on.
