From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 28 Nov 2023 23:08:27 +0000
Message-ID: <270727.r1754086695@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#pullrequestreview-1754086695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The composefs trick is only required so that we can have permissions on files in /etc and also because we are missing mutable and immutable files.

Was it considered to just rewrite the perl script in a compiled language and why was that discarded?

Also relying on an one of toy program in The critical chain with lots and lots of very specific define conditions does not feel great.
