From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.5 -> 0.3.6
Date: Fri, 10 Jan 2025 22:18:32 +0000
Message-ID: <372738.c2584508789@nixpkgs.nixlore.dev>
In-Reply-To: <372738@nixpkgs.nixlore.dev>
References: <372738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372738#issuecomment-2584508789
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we wait for the fix or... ?

It wouldn't build on darwin. Using 7zz results in a corrupted App Bundle on macOS, which wont start. 

It's unfortunate, but I think, we should wait for a fix. Who really needs the most recent version (on Linux anyways), might be fine with overriding the src in an Overlay imho.
