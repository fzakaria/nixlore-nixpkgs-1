From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor: Add missing debug package
Date: Sun, 03 Dec 2023 15:58:34 +0000
Message-ID: <271862.c1837524589@nixpkgs.nixlore.dev>
In-Reply-To: <271862@nixpkgs.nixlore.dev>
References: <271862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271862#issuecomment-1837524589
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure I understand, setting DEBUG=1 adds a bunch of helpful log messages, without them I would not have been able to debug a misconfiguration in my LDAP SSO

But running in debug is _not_ what you should do for a production deployment, and similarly you shouldn't include a debug-only dependency in the package.

In my opinion, if you need to run with `DEBUG=1`, then you should be modifying the service to make it work.
