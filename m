From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Sun, 24 Mar 2024 13:42:54 +0000
Message-ID: <296950.c2016814384@nixpkgs.nixlore.dev>
In-Reply-To: <296950@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#issuecomment-2016814384
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said, just `rm -r` this in the `postFixup`.

Alright, that is better than just leaving it to linger broken, you are right. I decided to remove all of `share` (would only have `applications` under it).
