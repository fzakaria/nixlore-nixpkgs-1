From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pam_ssh_agent_auth
Date: Fri, 27 Dec 2024 20:08:56 +0000
Message-ID: <368603.c2564000182@nixpkgs.nixlore.dev>
In-Reply-To: <368603@nixpkgs.nixlore.dev>
References: <368603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368603#issuecomment-2564000182
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. I bisected this to 2113dc2020181400045527fac221a30d42100a64 yesterday, but forgot to make an issue for it.

FWIW, Debian appears to already have a patch for this in sid:

https://sources.debian.org/src/pam-ssh-agent-auth/0.10.3-11/debian/patches/1000-gcc-14.patch/
