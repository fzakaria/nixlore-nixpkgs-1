From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Mon, 25 Nov 2024 16:40:59 +0000
Message-ID: <358646.c2498515353@nixpkgs.nixlore.dev>
In-Reply-To: <358646@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#issuecomment-2498515353
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to add a test, was waiting to get a review before I actually committed to writing it.

What should we test for? `enable -> user is created` and `disable -> user is created anyway`?
