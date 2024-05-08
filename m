From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcmanfm-qt: support svg icons
Date: Wed, 08 May 2024 22:21:55 +0000
Message-ID: <310198.c2101598023@nixpkgs.nixlore.dev>
In-Reply-To: <310198@nixpkgs.nixlore.dev>
References: <310198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310198#issuecomment-2101598023
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this locally, tested it and it works successfully :+1: 

Also, I don't think the problem was that pcmanfm-qt didn't support svg icons. Rather, it's because with qt6 the `qtsvg` dependency needs to be explicitly specified, whereas with qt5 it was already included with another package.
