From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 17:00:39 +0000
Message-ID: <349360.c2424086571@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2424086571
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > What about using `black --max-length 79` to ensure pep8 compliance & flake8 E501 rule? It would also make the diff easier to read in split mode (as it is ~90 chars)
> > 
> > 
> > I think we can just use ruff format and ruff check. Pretty much the same thing but also more potential lints and also faster.
> 
> Yeah, i suggested black because i've been using it for years ahah, has long has it complies with pep8 i believe it's fine

ruff format should be almost 100% compatible to black.
