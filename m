From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: Downgrade textual to 0.82 temporarily
Date: Wed, 01 Jan 2025 13:41:10 +0000
Message-ID: <365766.c2567014549@nixpkgs.nixlore.dev>
In-Reply-To: <365766@nixpkgs.nixlore.dev>
References: <365766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365766#issuecomment-2567014549
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package crashes for me with an `AssertionError`.

**Edit:**  I had better luck with updating `harlequin` to the latest commit, which supposedly fixes the issue with textual, and now it opens. However, I have an issue where it crashes whenever I type anything with `TypeError: expected string or bytes-like object, got 'tuple'`. I also tried updating textual to `1.0.0`, but the issue still persists.
