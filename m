From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 06:57:32 +0000
Message-ID: <330917.c2257607536@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2257607536
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we'll have to parse the `.SRCINFO` or `PKGBUILD` for the kernel version. Unfortunately, the patch sources aren't provided in a reproducible way as they just reference the master branch, so we'll need to hope that the linux-cachyos and kernel-patches repos aren't out of sync at the time of running the script.
