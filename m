From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.acme is very flaky
Date: Sat, 22 Feb 2025 10:39:33 +0000
Message-ID: <374792.c2676140614@nixpkgs.nixlore.dev>
In-Reply-To: <374792@nixpkgs.nixlore.dev>
References: <374792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374792#issuecomment-2676140614
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could split my work up a bit - the core of the new test suite is race free, but I have a couple of changes to propose to stabilise the web server tests. At least this way, the acme module does not go untested.
