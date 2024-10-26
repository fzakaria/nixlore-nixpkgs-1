From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {bintools-wrapper,cc-wrapper}: factor out Darwin SDK logic, allow paths relative to the Darwin SDK
Date: Sat, 26 Oct 2024 21:20:16 +0000
Message-ID: <351315.c2439739866@nixpkgs.nixlore.dev>
In-Reply-To: <351315@nixpkgs.nixlore.dev>
References: <351315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351315#issuecomment-2439739866
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still fails because `bintools-wrapper` has copy‐pasted code from `cc-wrapper` that didn’t get the https://github.com/NixOS/nixpkgs/pull/349589 treatment :(

I will open a PR to fix that, but I just undid the tests changes locally for now, and they pass successfully 🎉

Merging on the strength of that, I hope that is okay.
