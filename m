From: "chitochi" <chitochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-chickadee: init at 0.10.0
Date: Thu, 21 Dec 2023 22:16:33 +0000
Message-ID: <275493.c1866998939@nixpkgs.nixlore.dev>
In-Reply-To: <275493@nixpkgs.nixlore.dev>
References: <275493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275493#issuecomment-1866998939
X-GitHub-Login: chitochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the offer!
Maybe right now checking if the nix store path returned by this command `cat result/share/guile/site/3.0/chickadee/config.scm | grep "/libmpg123"` exists could help me? (with the `/libmpg123` removed, the part of the path just before)
The `strace` is a good idea too, if you have the time!
