From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Mon, 25 Nov 2024 16:52:50 +0000
Message-ID: <358646.c2498542658@nixpkgs.nixlore.dev>
In-Reply-To: <358646@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#issuecomment-2498542658
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> was waiting to get a review before I actually committed to writing it.

that makes sense to me :+1:


> What should we test for? `enable -> user is created` and `disable -> user is created anyway`?

yeah, i don't think much needs to be checked here, just that the basics are working
