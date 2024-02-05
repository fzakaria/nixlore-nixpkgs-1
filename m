From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Mon, 05 Feb 2024 06:46:55 +0000
Message-ID: <286341.c1926327733@nixpkgs.nixlore.dev>
In-Reply-To: <286341@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#issuecomment-1926327733
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since they separate their detection by linux/mac etc. I think we could get away with just moving util-linux to the linux section of buildInputs and wouldn't have the clash on darwin.

Fixed.
