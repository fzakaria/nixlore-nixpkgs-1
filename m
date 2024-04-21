From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Sun, 21 Apr 2024 07:58:24 +0000
Message-ID: <302688.c2067948647@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2067948647
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I forgot about `=` as a separator between the keyword and argument.

I just realised your initial version was correct, since sshd_config directives aren't separated by `=`.

All this confusion (my bad!) is making me think we'd really benefit from a test here, somehow.

It'd be really great to have a lighter openssh by default.
