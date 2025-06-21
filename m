From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 12:30:13 +0000
Message-ID: <413892.c2993556867@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2993556867
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `runTest` equally knows about the location of the test file.

https://github.com/NixOS/nixpkgs/pull/403839 knows it even better; it knows the whole imports closure, not just the top, and it can see through anonymous modules.

Sgtm, but also no problem to pivot to something else, e.g. directory based, if at some point that seems to be better.
