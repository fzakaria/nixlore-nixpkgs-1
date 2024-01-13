From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mpris-server: 0.8.1 -> 0.4.2; revert python-updates
Date: Sat, 13 Jan 2024 12:48:12 +0000
Message-ID: <280668.c1890445283@nixpkgs.nixlore.dev>
In-Reply-To: <280668@nixpkgs.nixlore.dev>
References: <280668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280668#issuecomment-1890445283
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written on the issue, the syntax used was introduced in Python 3.12 and the author is probably unaware. Could you update your commit message to say as much?

Ideally we could send a patch upstream to reestablish support for 3.11.
