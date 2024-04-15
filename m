From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove `python` from dependencies
Date: Mon, 15 Apr 2024 17:51:49 +0000
Message-ID: <304313.c2057491464@nixpkgs.nixlore.dev>
In-Reply-To: <304313@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313#issuecomment-2057491464
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. I don't agree much but OK ... I'll use `python3 = python3Minimal` then.

> And if you have python3 installed (which is the case on most systems), the system closure will be actually larger due to multiple instances of Python.

That might not always be true. For example, in our case, we don't use Python and it double the size of the closure.
