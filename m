From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest-modules-mainline: init
Date: Tue, 01 Jul 2025 23:34:01 +0000
Message-ID: <421602.c3025845233@nixpkgs.nixlore.dev>
In-Reply-To: <421602@nixpkgs.nixlore.dev>
References: <421602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421602#issuecomment-3025845233
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the best thing to do is to enable the in-tree modules by default and rename the out-of-tree modules, but not sure if it works just like that. So the users need to blacklist the in-tree modules when needed. Though, that might cause some mess for people using the out-of-tree modules. So this should get a fair note in the release notes. My approach providing both and letting the users choose allows a deprecation process, if that's wanted.
