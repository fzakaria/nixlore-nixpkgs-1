From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Beef
Date: Fri, 27 Sep 2024 19:13:19 +0000
Message-ID: <344087.c2379903715@nixpkgs.nixlore.dev>
In-Reply-To: <344087@nixpkgs.nixlore.dev>
References: <344087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344087#issuecomment-2379903715
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR, and it turns out the `build.sh` script worked the best.

Also, nixpkgs compiles libffi dynamically by default, which was also not acceptable (you could force it to compile it into a .a file but it didn't find some symbols for some reason)
