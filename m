From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.debugpy after #365740
Date: Fri, 27 Dec 2024 21:25:48 +0000
Message-ID: <368636.c2564041986@nixpkgs.nixlore.dev>
In-Reply-To: <368636@nixpkgs.nixlore.dev>
References: <368636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368636#issuecomment-2564041986
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but this one is specifically caused by using `.gitattributes`, not a force push. I ran into a similar problem before with ccache: https://github.com/NixOS/nixpkgs/issues/316524#issuecomment-2143662429
