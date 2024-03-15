From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39 can't be installed
Date: Fri, 15 Mar 2024 16:10:43 +0000
Message-ID: <295986.c1999989649@nixpkgs.nixlore.dev>
In-Reply-To: <295986@nixpkgs.nixlore.dev>
References: <295986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295986#issuecomment-1999989649
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduces for `python39.doc`, does not reproduce for `python3{10,11,12}.doc`. Given this info and the error itself, I _think_ this will be fixed by backporting python/cpython#98437. I can test this hypothesis and write up a PR in the next few hours.
