From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Thu, 03 Apr 2025 18:20:14 +0000
Message-ID: <395559.c2776591321@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2776591321
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that it is not related, but looking at it now, it might be. We need to pass the version stamp to the subpackage, which might be failing, as in the upstream, one passes the option directly to the chosen Go file. Not sure though.

We could of course build the package manually where it would work, but that is unnecessary work. We can just wait a bit, and see whether fixing this Go bug fixes the issue for us here.
