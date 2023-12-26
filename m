From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Tue, 26 Dec 2023 06:01:22 +0000
Message-ID: <275214.c1869281676@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1869281676
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also the go boostrapping tarball is also not setting this.

For golang, https://github.com/NixOS/nixpkgs/pull/276857. For java, https://github.com/NixOS/nixpkgs/pull/275205.

> Also I am not a big fan of the because now allowNonSourcePredicate requires a default list of things, otherwise nothing works but I also do not have a good solution to that.

This made me confused about why only the bootstrap jdk is there. So l thought it's better to make it clear which packages are not fully bootstrapable yet. I thought go is easy to bootstrap. And hopefully this can encourage people working on this.
