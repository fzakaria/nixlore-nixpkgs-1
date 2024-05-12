From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ark-pixel-font: fix build
Date: Sun, 12 May 2024 21:14:14 +0000
Message-ID: <310779.c2106376346@nixpkgs.nixlore.dev>
In-Reply-To: <310779@nixpkgs.nixlore.dev>
References: <310779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310779#issuecomment-2106376346
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about `bdffont` offhand, but `pixel-font-builder` uses `enum.StrEnum` which was only [added in python 3.11](https://docs.python.org/3/library/enum.html#enum.StrEnum), hence the restriction there.

I'll bump the version of `ark-pixel-font` though, thanks.
