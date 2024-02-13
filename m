From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.google-auth-oauthlib` build failure on x86_64-linux as of `8769e848`
Date: Tue, 13 Feb 2024 14:13:24 +0000
Message-ID: <288424.c1941609973@nixpkgs.nixlore.dev>
In-Reply-To: <288424@nixpkgs.nixlore.dev>
References: <288424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288424#issuecomment-1941609973
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not reproduce this, when I built the package it worked. Could it perhaps be some impurities in those tests? It seems it is some kind of port conflict (which the test seems to test).

Seems those tests have been reported to be flakey upstream a few times:
https://github.com/googleapis/google-auth-library-python-oauthlib/issues?q=is%3Aissue+test_run_local_server_occupied_port+is%3Aclosed
