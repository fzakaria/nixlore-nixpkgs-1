From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Sat, 03 May 2025 22:11:42 +0000
Message-ID: <397129.c2848831645@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2848831645
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, does that mean we need a different mitmCache for each platform, then run the update script for each platform to fix that? Do I understand the problem here correctly? If so, I would need some help with that because I only really have `x86_64-linux` machines. I guess I could set up a QEMU VM for each target, so if that's the only option I will give that a shot...

I might be able to tweak the [nixpkgs-review-gha](https://github.com/dtomvan/nixpkgs-review-gha) to upload build artifacts to trick GitHub into doing it for me...
