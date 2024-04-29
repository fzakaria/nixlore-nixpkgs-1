From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Mon, 29 Apr 2024 11:45:36 +0000
Message-ID: <307731.r2028240102@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#pullrequestreview-2028240102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a motivation here. 

I am guessing https://github.com/NixOS/nixpkgs/issues/297756#issuecomment-2082402329 ?

But there exists a comment that the issue is fixed with dbus-broker. nsspath is also not properly updated and there is another issue, which we cannot reproduce and maybe had something to do with nsspath.
