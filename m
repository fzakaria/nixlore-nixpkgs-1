From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loupe: argument list too long (error 7)
Date: Wed, 12 Jun 2024 15:54:00 +0000
Message-ID: <319321.c2163393365@nixpkgs.nixlore.dev>
In-Reply-To: <319321@nixpkgs.nixlore.dev>
References: <319321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319321#issuecomment-2163393365
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failed to create private DBus connection

Hmm, yeah, this would require more set up to get it working. The front-end communicates with the back-end over sockets that need to be established.

> Should I close this issue?

I guess we can always reopen when we can reproduce it again.
