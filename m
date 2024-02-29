From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Thu, 29 Feb 2024 13:26:30 +0000
Message-ID: <282401.c1971135431@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#issuecomment-1971135431
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth: I think this is finally ready for a second look.  I believe I did this as closely as possible as to what you originally envisioned.  See the commit message in ab45d3118634ad3cd0c319e5bdb42e31524ecb0d which explains the balance that I had to strike to get this to work while breaking existing expectations/workflows as little as possible.

I can also clean up the commit history if desired (although I'm guessing this change is small enough to just squash merge it), but I'm leaving the commit history as-is for now so that the original thought process is preserved.
