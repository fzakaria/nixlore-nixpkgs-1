From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: add support for building with LDAP database
Date: Sun, 04 Feb 2024 23:18:29 +0000
Message-ID: <286043.c1925964216@nixpkgs.nixlore.dev>
In-Reply-To: <286043@nixpkgs.nixlore.dev>
References: <286043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286043#issuecomment-1925964216
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will need to be retargeted at staging

Sure thing, I will try to do it tomorrow (I hope I can pull that off, sounds kind of scary).

> One thing you may discover though is that without a version of this package building with ldap support anymore, it may get broken without anyone noticing.

I think this needs a proper NixOS test in the future, but I will leave that for another PR. If your guess is true, then the lack of an integration test is exactly the reason why LDAP support got disabled without anyone noticing.
