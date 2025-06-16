From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtypec: init at 0.6.1
Date: Mon, 16 Jun 2025 00:27:16 +0000
Message-ID: <270763.c2974796620@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763#issuecomment-2974796620
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now I got the binary building, but it seems wrong to have `libtypec` the library depend on `gtk3`.

What's the best way to handle something like this? Two different package definitions?
