From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest-modules-mainline: init
Date: Thu, 03 Jul 2025 08:32:04 +0000
Message-ID: <421602.c3031372672@nixpkgs.nixlore.dev>
In-Reply-To: <421602@nixpkgs.nixlore.dev>
References: <421602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421602#issuecomment-3031372672
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get in a package meanwhile? Any suggestions on the current approach?

No matter what we'll do, I don't think adding a package temporarily as a workaround is a good idea. I wouldn't even expect the build-process to be super expensive.

If there's a general trend to use the mainline module by default, I think it's fine to follow suit. No strong opinion though since I haven't touched the vbox ecosystem in a long time.
