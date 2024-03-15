From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keila: init at 0.15.1
Date: Fri, 15 Mar 2024 16:07:23 +0000
Message-ID: <296181.c1999983496@nixpkgs.nixlore.dev>
In-Reply-To: <296181@nixpkgs.nixlore.dev>
References: <296181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296181#issuecomment-1999983496
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some further research it's clear that the future service module is supposed to set the `RELEASE_COOKIE` environment variable. There are examples in the pleroma and mobilizon and akkoma services.

So as far as I can tell this package works and is done.
