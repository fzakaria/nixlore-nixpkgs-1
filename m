From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us on nix-os unstable won't launch and maxes out system memory usage
Date: Wed, 15 Jan 2025 09:20:59 +0000
Message-ID: <371488.c2592092133@nixpkgs.nixlore.dev>
In-Reply-To: <371488@nixpkgs.nixlore.dev>
References: <371488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371488#issuecomment-2592092133
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone been able to trace or identify the cause for the memory leak?
I tried bisecting nixpkgs history but the recent changes seem unrelated or reverting them has no effect.

If other systems can run the latest version and aren't affected by the leak it's a very puzzling one.
Not even sure if the leak is in Zoom or some faulty library that the binary uses.

----

`6.2.10.43047` is very painful to use here due to the SSO issues and also due to intermittent working but then forcefully signing me out the next day. From this I agree with the sentiment above that pinning the previous working version is not a satisfactory "fix".

The SSO issue seems to be gone in newer Zoom versions, at least with `flakpak` 's `6.3.0 (5527)` stable version, which works.
