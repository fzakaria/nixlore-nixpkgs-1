From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 10 Mar 2024 12:27:23 +0000
Message-ID: <285233.c1987210345@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1987210345
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gvolpe looks like `mimiSupport` is also failing. `mimiSupport` works if i change it to use `postFixup` instead of `postInstall`: try the same with mimeo?
