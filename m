From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovide: add missing cctools.libtool dependency
Date: Sat, 16 Nov 2024 08:17:34 +0000
Message-ID: <354914.c2480475454@nixpkgs.nixlore.dev>
In-Reply-To: <354914@nixpkgs.nixlore.dev>
References: <354914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354914#issuecomment-2480475454
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, but you’re right that this broke eval on Linux and I should have caught that – I didn’t see as I wasn’t pinged on the subsequent issue. I will send a PR to fix it now.

(FWIW I am more lenient about merging fixes into `staging-next` since changes do not immediately hit the release channels without review of regressions anyway – unfortunately this one fell through the cracks.)
