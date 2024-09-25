From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: make ld-wrapper mimic GNU ld behavior with dynlink
Date: Wed, 25 Sep 2024 08:37:10 +0000
Message-ID: <344353.c2373431840@nixpkgs.nixlore.dev>
In-Reply-To: <344353@nixpkgs.nixlore.dev>
References: <344353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344353#issuecomment-2373431840
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did we rule out fixing lld?  This is going to be very difficult to get right — right now you're identifying linked objects by checking for .o, but they could have any time, and in fact shared objects are quite likely to be called .so, right?
