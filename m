From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Tue, 26 Dec 2023 00:25:48 +0000
Message-ID: <275214.c1869165617@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1869165617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the go boostrapping tarball is also not setting this.

Also I am not a big fan of the because now allowNonSourcePredicate requires a default list of things, otherwise nothing works but I also do not have a good solution to that.
