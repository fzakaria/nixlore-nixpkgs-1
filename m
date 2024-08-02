From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme.certs.<name>.dnsProvider = "acme-dns"` permissions error
Date: Fri, 02 Aug 2024 15:58:50 +0000
Message-ID: <331805.c2265702254@nixpkgs.nixlore.dev>
In-Reply-To: <331805@nixpkgs.nixlore.dev>
References: <331805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331805#issuecomment-2265702254
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! Thank you, that works!

It would definitely be worth putting that in the documentation for `credentialFiles`, would have saved me an hour
