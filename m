From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zx: 7.2.3 -> 8.1.2
Date: Tue, 07 May 2024 12:28:14 +0000
Message-ID: <309121.c2098291756@nixpkgs.nixlore.dev>
In-Reply-To: <309121@nixpkgs.nixlore.dev>
References: <309121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309121#issuecomment-2098291756
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> renewing my approval, but as mentioned above we should wait until 24.05

@getchoo Thank you.

Can you confirm, however, that this should **not be merged as-is** after 24.05 is released, given it would modify the wrong release notes? (I'm validating whether I understood the release cycle "rules")
Putting in in another way: did I understand correctly this package will not and must not reach the `nixos-24.05`, not even via a backport (as it would introduce breaking changes)? Just ensuring this doesn't get merged by mistake, given it's already approved. (couldn't find an appropriate label for this situation)
