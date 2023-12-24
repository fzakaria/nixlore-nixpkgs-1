From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Sun, 24 Dec 2023 18:42:59 +0000
Message-ID: <275281.c1868574745@nixpkgs.nixlore.dev>
In-Reply-To: <275281@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#issuecomment-1868574745
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wouldn't be that hard to make this PR switch to a `systemd.tmpfiles` setup with a non-`DynamicUser`. Due to no real consensus regarding the issue, I'll merge this as is.
