From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nginx
Date: Sun, 13 Oct 2024 20:58:17 +0000
Message-ID: <347946.c2409128513@nixpkgs.nixlore.dev>
In-Reply-To: <347946@nixpkgs.nixlore.dev>
References: <347946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347946#issuecomment-2409128513
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The actual usage I have is adding nginx as a build input in my flake using nixpkgs.

That does not tell me anything. Please clarify.

> Why is Perl a hard dependency of nginx?

Perl is a dependency deep down the dependency tree and used for many things that are required to even build the dependencies of nginx. You're not going to get rid of perl in your build-time closure.

***

We need two things from you:

1. The exact revision of Nixpkgs that you experience the error on.
2. A command that uses this revision of nixpkgs and has a build error.
