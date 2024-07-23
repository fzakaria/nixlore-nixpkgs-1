From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: Can't `. ranger` to keep current directory
Date: Tue, 23 Jul 2024 12:00:02 +0000
Message-ID: <265438.c2245040625@nixpkgs.nixlore.dev>
In-Reply-To: <265438@nixpkgs.nixlore.dev>
References: <265438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265438#issuecomment-2245040625
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible workaround is to use [yazi](https://github.com/sxyazi/yazi), which has a that functionality available as an alias as well:
https://yazi-rs.github.io/docs/quick-start#shell-wrapper

Yazi is also a lot faster than ranger, and is regularly getting new releases.

EDIT:
I feel a bit bad for saying this, right in front of one of the maintainers of ranger.
Sorry @toonn, just know that imitation is the highest form of flattery, and ranger has spawned a whole slew of copycats!
