From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2024-09-30
Date: Thu, 03 Oct 2024 12:21:58 +0000
Message-ID: <345534.c2391283391@nixpkgs.nixlore.dev>
In-Reply-To: <345534@nixpkgs.nixlore.dev>
References: <345534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345534#issuecomment-2391283391
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I mixed things up (while working on #345980 I had to isolate three distinct issues).

Yes, that's an issue on Linux 6.11 (and IIRC even 6.10?).
But tbh, Rust is experimental and IIRC there's nothing interesting in 6.11 and we have a working state for testing/6.12 with #345980 for both x86_64-linxu and aarch64-linux, so I'm inclined to just mark the Rust support as broken for these.

Opinions @alyssais @k900?
