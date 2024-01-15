From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Mon, 15 Jan 2024 10:13:47 +0000
Message-ID: <281034.c1891797788@nixpkgs.nixlore.dev>
In-Reply-To: <281034@nixpkgs.nixlore.dev>
References: <281034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281034#issuecomment-1891797788
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just wondering, how did that make its way to unstable without the tests catching it? Poetry seems a reasonably well used and depended on package.


Maybe `poetry-core` is depended upon, but AFAIK `poetry` isn't used much inside nixpkgs
