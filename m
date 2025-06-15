From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards better maintainer pings: Split up package sets into separate files
Date: Sun, 15 Jun 2025 18:12:10 +0000
Message-ID: <417010.c2974460239@nixpkgs.nixlore.dev>
In-Reply-To: <417010@nixpkgs.nixlore.dev>
References: <417010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417010#issuecomment-2974460239
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the neovim space, this has been something I've contemplated before. Right now we are managing a custom update script that can generate the large single file, which has lots of issues for maintainability and proposed solutions face similar issues. If we were to break it up into separate files then we can use a normal update mechanism per derivation and use a custom update script just when wanting to do batch updates. I did this for the yazi plugin set as an experiment to see how it worked instead of starting off with a single file approach.
