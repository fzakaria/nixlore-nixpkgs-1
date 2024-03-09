From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.email-validator: 2.1.0 -> 2.1.1
Date: Sat, 09 Mar 2024 12:24:31 +0000
Message-ID: <293715.c1986843073@nixpkgs.nixlore.dev>
In-Reply-To: <293715@nixpkgs.nixlore.dev>
References: <293715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293715#issuecomment-1986843073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could never download the src tarball from archive.org. It would always run into an HTTP 404 for me. Hence, in #294305 I migrated the package to the pypi sdist source, which should be the obvious choice in that situation.
