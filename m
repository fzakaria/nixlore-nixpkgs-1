From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [jupyter-notebook] regression: command mode keyboard shortcuts broke with jupyterlab-4.0.7
Date: Thu, 18 Jan 2024 09:37:30 +0000
Message-ID: <280539.c1898122049@nixpkgs.nixlore.dev>
In-Reply-To: <280539@nixpkgs.nixlore.dev>
References: <280539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280539#issuecomment-1898122049
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried firefox and chromium (the latter of which I've never used before on this machine so it's an empty profile) and they both have the same effect. I can also make the effect reliably appear/go away by switching between the problematic commit (39bd27fd2e71dbcf87efdb675500496fa3cd2633) and ts parent (8d17fb2bc6a105ddf06b4e20b0ff6829f4bf8863).

The difference between the two commits you pointed at is nil- I was sharing those commits as ones I had tested to rule out the possibility it was working for you on (an unnamed) master commit at the time of your testing.

To clarify what works for you, if you open a notebook with this version (39bd27fd2e71dbcf87efdb675500496fa3cd2633), and create a cell, you can use the j/k and up/down arrows to move between cells? What browser are you using?
