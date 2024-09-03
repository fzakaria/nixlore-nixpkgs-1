From: "yasunori0418" <yasunori0418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: enable on unix platforms
Date: Tue, 03 Sep 2024 13:16:04 +0000
Message-ID: <339149.c2326501450@nixpkgs.nixlore.dev>
In-Reply-To: <339149@nixpkgs.nixlore.dev>
References: <339149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339149#issuecomment-2326501450
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/339149#discussion_r1741504925

> Platforms should still be set and to include darwin and other unix systems platforms.unix or to inclide non unix systems could also be set to platforms.all

Based on the above comment, I tried changing `platforms = platforms.unix` with commit `2433b4f`.
And the build with this fix appears to be working normally.
-> https://github.com/NixOS/nixpkgs/pull/339149#issuecomment-2326279912
