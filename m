From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 23:46:47 +0000
Message-ID: <326368.c2264225679@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#issuecomment-2264225679
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not figured out yet which unittest there needs to be disabled for the build to work, 

I just gave you the solution.

> but `cobang` works on my PC.

The reference must be nixpkgs master. And it is failing at nixpkgs master. While I understand the problem was not introduced by you, and the changes you are proposing are unrelated. We should be fixing it. And I already gave you the solution.

> It was something I wanted to look into it more after this merge request (made it before I learned that the `python-zbar` package broke) and try to make a pull request with a fix and maybe become a maintainer of that package too, since it does not have one currently

Let's do this in this PR since I'm already reviewing this. (You are saving yourself time.)
