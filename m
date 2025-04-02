From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: 0.5.0 -> 0.6.0
Date: Wed, 02 Apr 2025 13:29:55 +0000
Message-ID: <395481.c2772573292@nixpkgs.nixlore.dev>
In-Reply-To: <395481@nixpkgs.nixlore.dev>
References: <395481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395481#issuecomment-2772573292
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic functionality seems OK as far as my usecase at least, and the [upstream changelog](https://github.com/google/der-ascii/releases/tag/v0.6.0) suggests minor changes:
```
Add support for RELATIVE-OID

Mirroring the 1.2.3 syntax for OIDs, a relative OID is .1.2.3. Note this
does mean .1 will be read as a relative OID, but 0.1 was already read as
an OID. If we ever feel the need to support ASN.1's weird floating point
bits, we'll probably need to do something more complicated anyway.

This seems to have some precedent in at least the examples of RFC 9090.
Interestingly, https://oid-base.com/faq.htm#mib cites the opposite
convention.
```
