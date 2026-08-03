From: "socketpair" <socketpair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sstp: server certificate verification fails
Date: Mon, 03 Aug 2026 08:15:56 +0000
Message-ID: <395206.c5163920989@nixpkgs.nixlore.dev>
In-Reply-To: <395206@nixpkgs.nixlore.dev>
References: <395206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395206#issuecomment-5163920989
X-GitHub-Login: socketpair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly the same problem in Fedora 44 (`--ca-cert /etc/ssl/certs/ca-bundle.crt` helps). Before Fedora updates, it worked.

```
$ sstpc --version
sstp-client version 1.0.18
```
