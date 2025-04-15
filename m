From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: remove redundant policy
Date: Tue, 15 Apr 2025 11:21:33 +0000
Message-ID: <398811.c2804713112@nixpkgs.nixlore.dev>
In-Reply-To: <398811@nixpkgs.nixlore.dev>
References: <398811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398811#issuecomment-2804713112
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, there are two kinds of system-wide policies (in case of Librewolf): the ones in the wrapper (see the Librewolf build recipe) and `/etc/firefox` ones. And for me, the latter (which was mostly empty) completely overrode the former:
1. Pocket was still enabled
2. Librewolf ignored `~/.librewolf/native-messaging-hosts` and used `~/.mozilla/native-messaging-hosts` instead (i'm using KeepassXC integration)
3. Extra search engines weren't applied
