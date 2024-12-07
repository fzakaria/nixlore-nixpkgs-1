From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Camelot fails because of missing ghostscript dependency
Date: Sat, 07 Dec 2024 22:42:17 +0000
Message-ID: <362939.c2525332251@nixpkgs.nixlore.dev>
In-Reply-To: <362939@nixpkgs.nixlore.dev>
References: <362939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362939#issuecomment-2525332251
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might need to package the [ghostscript Python package](https://pypi.org/project/ghostscript/) to successfully build the package—apologies for the inconvenience. In the meantime, you could consider using a tool like [devenv](https://devenv.sh/) to run your program.
