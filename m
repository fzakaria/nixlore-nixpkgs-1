From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Tue, 26 Nov 2024 14:49:38 +0000
Message-ID: <358646.c2501015418@nixpkgs.nixlore.dev>
In-Reply-To: <358646@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#issuecomment-2501015418
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not, I do not use userborn and nor do I have an understanding of it.

Currently implementing tests for system users (which can also be disabled by this system), might take a look afterwards.

Edit: judging by the module, userborn will also try to access `user.name` and fail. A similar filterAttrs trick might work here.
