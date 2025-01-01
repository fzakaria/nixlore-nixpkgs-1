From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.*: Add mesa.llvmpipeHook, re-allow affected test(s)
Date: Wed, 01 Jan 2025 14:23:55 +0000
Message-ID: <369525.c2567029178@nixpkgs.nixlore.dev>
In-Reply-To: <369525@nixpkgs.nixlore.dev>
References: <369525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369525#issuecomment-2567029178
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this locally - neither on master, nor in the merged state that `nixpkgs-review` provides.

Is this failure reproducible for you, or flaky? If this is reproducible, or not *too* flaky, and assuming this is maybe an issue with DBus getting spun up & shut down by multiple tests with unfortunate timing, does setting `enableParallelChecking = false` in `ayatana-indicator-sound` help?
