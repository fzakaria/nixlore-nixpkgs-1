From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Fri, 23 May 2025 08:56:03 +0000
Message-ID: <368598.c2903758206@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-2903758206
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It only took 30 years to make it this simple! 🤣

;)

> If you update to `25-ea+23` I promise to test this PR on darwin-aarch64 and linux-aarch64.

thanks for the reminder, done.

(longer-term I'd like 'exotic' JDKs like EA versions to live outside of nixpkgs, but that's not entirely trivial. I'd be worth investigating if we could plug the output of `generate-sources.py` into https://codeberg.org/raboof/nix-jabba instead)
