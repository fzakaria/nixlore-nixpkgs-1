From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx with acme binds to port 8000 for unknown reason
Date: Fri, 20 Dec 2024 15:27:16 +0000
Message-ID: <360775.c2557219939@nixpkgs.nixlore.dev>
In-Reply-To: <360775@nixpkgs.nixlore.dev>
References: <360775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360775#issuecomment-2557219939
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is #293897 (though that issue doesn't mention that it actually binds to 8000 on vhosts with no `listen` when running as non-root, instead positing that nginx discards the vhost completely).
