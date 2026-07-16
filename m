From: "caguiclajmg" <caguiclajmg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_202101w: init at 1.0.2
Date: Thu, 16 Jul 2026 09:55:44 +0000
Message-ID: <420219.c4990531625@nixpkgs.nixlore.dev>
In-Reply-To: <420219@nixpkgs.nixlore.dev>
References: <420219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420219#issuecomment-4990531625
X-GitHub-Login: caguiclajmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember having to patch the library to get this to work, presumably just my environment not meeting conditions for the filter to use the non-MT library.

Doesn't hurt either way and probably fixes it on other printers (I only tested this on L3210). Fixed.
