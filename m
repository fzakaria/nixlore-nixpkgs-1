From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Thu, 05 Dec 2024 22:10:34 +0000
Message-ID: <362210.c2521571866@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2521571866
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also think of making `--private-users=pick` the default, because of the massive security boost.
Though `nixos-container root-login` currently does not map `root` UID/GID to the container user namespace, have to use `nixos-container login` for that when using `--private-user=`.

edit: fixed in last commit.
