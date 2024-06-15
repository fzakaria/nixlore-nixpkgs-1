From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openssl fails to cross compile to android
Date: Sat, 15 Jun 2024 12:58:15 +0000
Message-ID: <319863.c2169536649@nixpkgs.nixlore.dev>
In-Reply-To: <319863@nixpkgs.nixlore.dev>
References: <319863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319863#issuecomment-2169536649
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably look into this mid next week (currently on vacation). From skimming over your log, it is may sufficient, to disable the ktls build option for android.
