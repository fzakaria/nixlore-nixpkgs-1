From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: 1.21.6 -> 1.21.7
Date: Wed, 07 Feb 2024 06:54:28 +0000
Message-ID: <286825.r1867019939@nixpkgs.nixlore.dev>
In-Reply-To: <286825@nixpkgs.nixlore.dev>
References: <286825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286825#pullrequestreview-1867019939
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM :)
Tested on Linux x86_64.

I have a Query about:
`export GOROOT_FINAL=$out/share/go` [line 123]

Go 1.21 dropped support for it, so I was wondering if we should keep it or drop it as well :) [Applicable for #286849 as well]

Reference: https://github.com/golang/go/issues/62047
