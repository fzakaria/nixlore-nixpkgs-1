From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: Can't open files
Date: Tue, 25 Feb 2025 19:27:31 +0000
Message-ID: <379277.c2683061740@nixpkgs.nixlore.dev>
In-Reply-To: <379277@nixpkgs.nixlore.dev>
References: <379277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379277#issuecomment-2683061740
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like `nautilus` not being able to see either `XDG_DATA_DIRS` or `PATH`, and when you run it in a terminal, it inherits the correct variables.

See also https://github.com/NixOS/nixpkgs/issues/177900#issuecomment-1963121574 and https://github.com/NixOS/nixpkgs/issues/109546#issuecomment-765601815
