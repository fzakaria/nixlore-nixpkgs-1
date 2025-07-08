From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.growPartition: fix unit crashing for encrypted devices
Date: Tue, 08 Jul 2025 19:19:10 +0000
Message-ID: <398635.c3050051517@nixpkgs.nixlore.dev>
In-Reply-To: <398635@nixpkgs.nixlore.dev>
References: <398635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398635#issuecomment-3050051517
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't understand what this is trying to fix.  Who do you have `boot.growPartition = true` in your config if you have a root partition that can not be grown? Just remove the `boot.growPartition = true` option?

Silently skipping what `boot.growPartition` does at runtime doesn't seem helpful to me.
