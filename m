From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcevcdec: only enable avx2 when supported in hostPlatform: ffmpeg-full: renable lcevcdec
Date: Mon, 10 Feb 2025 18:17:43 +0000
Message-ID: <379413.r2606782920@nixpkgs.nixlore.dev>
In-Reply-To: <379413@nixpkgs.nixlore.dev>
References: <379413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379413#pullrequestreview-2606782920
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashes on my non-AVX CPU.

Note that this CPU has no AVX at all; it might be enabling AVX (1).

It should also not do that though.
