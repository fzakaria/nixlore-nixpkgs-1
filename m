From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 3.3.3 -> 3.4.0
Date: Fri, 03 Nov 2023 13:20:17 +0000
Message-ID: <265222.c1792425832@nixpkgs.nixlore.dev>
In-Reply-To: <265222@nixpkgs.nixlore.dev>
References: <265222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265222#issuecomment-1792425832
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265222` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- audacity

It builds without problems. But I got the same errors as you:

> Unable to load the "mod-opus" module.
Error: Inappropriate ioctl for device

I only got these error once. After a restart they disappeared.
