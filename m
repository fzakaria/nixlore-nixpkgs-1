From: "dietmarw" <dietmarw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 10:18:43 +0000
Message-ID: <281814.c1900129714@nixpkgs.nixlore.dev>
In-Reply-To: <281814@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#issuecomment-1900129714
X-GitHub-Login: dietmarw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, `-A` is supposed to point at the attribute in `default.nix`, not the file itself. I think `nix-shell --pure -A bsync` should work?

Not really since there is no bsync installed on my system. Only the one I'm building. On another machine, I include that local package as part of my home-config. But I don't have access to that one right now.
