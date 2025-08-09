From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openblas: increase NUM_THREADS to 256
Date: Sat, 09 Aug 2025 12:58:39 +0000
Message-ID: <398532.c3170698388@nixpkgs.nixlore.dev>
In-Reply-To: <398532@nixpkgs.nixlore.dev>
References: <398532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398532#issuecomment-3170698388
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ttuegel or others, is it possible to increase NUM_THREADS so that Openblas can be used out of the box on machines with more than 64 threads?

I'm using a dual EPYC machine with 256 threads and need to do a large rebuild on every change.
