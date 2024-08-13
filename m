From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cowsay: -l option not handled in perl-5.38.2
Date: Tue, 13 Aug 2024 19:41:51 +0000
Message-ID: <327961.c2286999381@nixpkgs.nixlore.dev>
In-Reply-To: <327961@nixpkgs.nixlore.dev>
References: <327961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327961#issuecomment-2286999381
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, looks like this warning happens because `share/cowsay/site-cows` is empty and has no parseable cow files.
