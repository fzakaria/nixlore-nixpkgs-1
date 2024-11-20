From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.18.0 -> 20.18.1
Date: Wed, 20 Nov 2024 22:16:31 +0000
Message-ID: <357609.c2489648250@nixpkgs.nixlore.dev>
In-Reply-To: <357609@nixpkgs.nixlore.dev>
References: <357609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357609#issuecomment-2489648250
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the LLVM 19 patches are breaking the backport. Could you open a manual backport for 24.11 and then we can get the bot to do 24.05?
