From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/darkhttpd: fails to bind to ipv4 because of --ipv6 argument
Date: Thu, 21 Mar 2024 09:41:13 +0000
Message-ID: <297010.c2011759847@nixpkgs.nixlore.dev>
In-Reply-To: <297010@nixpkgs.nixlore.dev>
References: <297010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297010#issuecomment-2011759847
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like an upstream darkhttpd issue to me - it should absolutely accept an ipv4 address even with ipv6 enabled and I don't really see how we can work around that other than blowing up with an `assert`. Have you opened an issue upstream?

Great work on the test though - any chance you can open a PR with that change with the ipv6 commented out?
