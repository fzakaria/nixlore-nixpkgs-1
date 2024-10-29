From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DocBook schemas: refactor to the unified `docbook` package, add 5.1 and 5.2
Date: Tue, 29 Oct 2024 08:33:00 +0000
Message-ID: <351706.c2443564731@nixpkgs.nixlore.dev>
In-Reply-To: <351706@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706#issuecomment-2443564731
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres has been working on this. See #351040

I think my refactoring is nearer to completion until now.

And the naming conventions differ: the `docbook5` package refers to `docbook_5_0` here and `docbook-5` there; `docbook_xml_dtd_45` to `docbook_4_5` here and `docbook-xml-dtd-4_5` there. I don't know which ones are canonical in Nixpkgs, though. Are the version differences analogue to `racket` and `racket_7_9`, or `julia_110` and `julia_19`, or `firefox` and `firefox-devedition`?
