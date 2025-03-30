From: "julius-boettger" <julius-boettger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: failed to load steamui.so
Date: Sun, 30 Mar 2025 15:23:01 +0000
Message-ID: <388721.c2764612448@nixpkgs.nixlore.dev>
In-Reply-To: <388721@nixpkgs.nixlore.dev>
References: <388721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388721#issuecomment-2764612448
X-GitHub-Login: julius-boettger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, using Linux kernel version 6.14 seems to fix this for me. I just checked again, I still encounter this issue when using kernel version 6.12 or 6.13.
