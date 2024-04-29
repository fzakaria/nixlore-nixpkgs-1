From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rq: fix build on darwin
Date: Mon, 29 Apr 2024 20:52:13 +0000
Message-ID: <307790.r2029615147@nixpkgs.nixlore.dev>
In-Reply-To: <307790@nixpkgs.nixlore.dev>
References: <307790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307790#pullrequestreview-2029615147
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit ugly, but as redis doesn't support listening on localhost with a cli parameter okay for me.

Please target against `master`. I said that incorrectly before, but 68a17d0de410ed5643660a460ed91499126fb3b0 is in master.
