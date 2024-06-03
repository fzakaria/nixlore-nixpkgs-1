From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bCacheFS as root that worked (and continues to work) on 23.11 fails on 24.05
Date: Mon, 03 Jun 2024 06:37:53 +0000
Message-ID: <316396.c2144388784@nixpkgs.nixlore.dev>
In-Reply-To: <316396@nixpkgs.nixlore.dev>
References: <316396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316396#issuecomment-2144388784
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd assume boot logs, like you included here, fstab, your kernel version. And the output of `bcachefs show-super`
