From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL broken in firefox-bin 121.0.1
Date: Sun, 21 Jan 2024 07:32:18 +0000
Message-ID: <282112.c1902541804@nixpkgs.nixlore.dev>
In-Reply-To: <282112@nixpkgs.nixlore.dev>
References: <282112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282112#issuecomment-1902541804
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebGL works when rolling back Mesa to 6fe9a866d91219a496a9bb9115bbc27711c88173, so it seems that the cause is abd1d7f93319df76c6fee7aee7ecd39ec6136d62, updating Mesa from 23.1.7 to 23.3.1, but I don't know why. @colemickens, @primeos, @vcunat, do you have any clue?
