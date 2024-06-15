From: "res0Nanz" <res0Nanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sourcehut.git: permission issues for `fcgiwrap` after upgrading to 24.05
Date: Sat, 15 Jun 2024 18:23:33 +0000
Message-ID: <317865.c2170470561@nixpkgs.nixlore.dev>
In-Reply-To: <317865@nixpkgs.nixlore.dev>
References: <317865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317865#issuecomment-2170470561
X-GitHub-Login: res0Nanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breaking change seems to be git/git@f4aa8c8bb11dae6e769cd930565173808cbb69c8. I just ran into the same issue trying to configure `git-http-backend` on an nginx server. I ended up starting `git-fcgiwrap.service` with permission `git:git`, which is the same as the second option you provide.
