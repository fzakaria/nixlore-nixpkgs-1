From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: use ssh instead of rsh.
Date: Wed, 09 Oct 2024 23:26:39 +0000
Message-ID: <347374.c2403613749@nixpkgs.nixlore.dev>
In-Reply-To: <347374@nixpkgs.nixlore.dev>
References: <347374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347374#issuecomment-2403613749
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just because it's possible to make it work doesn't mean it makes sense to require an extra environment variable be defined just so that cvs will behave the way its own authors describe.

There are tutorials on the Internet suggesting to set environment variables in order to use CVS:
https://alvinalexander.com/blog/post/cvs/login-cvs-server-using-ssh/

And this is supported by the documentation:
https://www.gnu.org/software/trans-coord/manual/cvs/html_node/Connecting-via-rsh.html

> I've just migrated my work computer from Ubuntu to NixOS. Ubuntu's cvs package does not attempt to use rsh.

Nice.
Can I have a look at the build scripts Ubuntu uses to build CVS, so that I can adapt them to Nixpkgs?
