From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcevcdec: only enable avx2 when supported in hostPlatform: ffmpeg-full: renable lcevcdec
Date: Wed, 12 Mar 2025 17:00:49 +0000
Message-ID: <379413.c2718541956@nixpkgs.nixlore.dev>
In-Reply-To: <379413@nixpkgs.nixlore.dev>
References: <379413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379413#issuecomment-2718541956
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does appear to run on my non-AVX CPU now; at least insofar as to not crash on `--help`.
