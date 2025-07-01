From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{qtile,qtile-extras}: Seperate to distint tests
Date: Tue, 01 Jul 2025 13:19:09 +0000
Message-ID: <421427.c3023993251@nixpkgs.nixlore.dev>
In-Reply-To: <421427@nixpkgs.nixlore.dev>
References: <421427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421427#issuecomment-3023993251
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that is quicker when you have a checkout :) Anyway, ofborg ran it, and `qtile`'s fine, but `qtile-extras` times out. I don't see an relevant obvious error in the log. Maybe running it interactively could show what's wrong?

I think it's because of this 
![image](https://github.com/user-attachments/assets/fd236ae0-39d5-4690-b70d-8bac85ce1bf6)

instead of `qtile-extras` I have `qtile`
