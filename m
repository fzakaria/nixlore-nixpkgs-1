From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fontforge: disable for python 3.9 and older
Date: Wed, 17 Jul 2024 12:16:13 +0000
Message-ID: <327893.c2233180544@nixpkgs.nixlore.dev>
In-Reply-To: <327893@nixpkgs.nixlore.dev>
References: <327893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327893#issuecomment-2233180544
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/3/library/sysconfig.html#sysconfig.get_preferred_scheme

This function was only introduced in 3.10.
