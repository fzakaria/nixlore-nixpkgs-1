From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils looks for its config file at ${pkgs.mailutils}/etc/mailutils.conf instead of /etc/mailutils.conf
Date: Sat, 23 Mar 2024 15:14:48 +0000
Message-ID: <297477.c2016521757@nixpkgs.nixlore.dev>
In-Reply-To: <297477@nixpkgs.nixlore.dev>
References: <297477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297477#issuecomment-2016521757
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know label should work:
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
unless cherry-pick or something else fails.
