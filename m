From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_scx: init at 6.10
Date: Tue, 30 Jul 2024 07:26:32 +0000
Message-ID: <331014.c2257658751@nixpkgs.nixlore.dev>
In-Reply-To: <331014@nixpkgs.nixlore.dev>
References: <331014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331014#issuecomment-2257658751
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could have got the sched-ext patches from the official repo, but they are not up-to-date.

They have the patches for `6.10.1` and it does not apply on `6.10.2` which is the current version on nixpkgs.

https://github.com/sched-ext/scx-kernel-releases
