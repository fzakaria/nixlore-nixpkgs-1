From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove `python` from dependencies
Date: Mon, 15 Apr 2024 17:11:13 +0000
Message-ID: <304313.c2057422676@nixpkgs.nixlore.dev>
In-Reply-To: <304313@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313#issuecomment-2057422676
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Minimal` does not contain some things that are generally taken for granted. It would need to be thoroughly tested.

And if you have `python3` installed (which is the case on most systems), the system closure will be actually larger due to multiple instances of Python.
