From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 15:58:50 +0000
Message-ID: <385960.c2963373263@nixpkgs.nixlore.dev>
In-Reply-To: <385960@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#issuecomment-2963373263
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased, squashed, and force-pushed.

- `sortArray` now replaces the contents of the its output argument instead of appending
- `sortArray` includes better documentation (with references!) for the behavior of `printf` and `sort`
- `getMapKeys` now replaces the contents of its output argument instead of appending
