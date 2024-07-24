From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usbutils is missing usbreset binary
Date: Wed, 24 Jul 2024 10:33:11 +0000
Message-ID: <329617.c2247551386@nixpkgs.nixlore.dev>
In-Reply-To: <329617@nixpkgs.nixlore.dev>
References: <329617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329617#issuecomment-2247551386
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI in Debian, it seems that they also needed to adapt their automatic building tools to accommodate for usbreset (see line 12 & 16 [in a recent source](https://sources.debian.org/src/usbutils/1%3A017-3/debian/rules/)).
