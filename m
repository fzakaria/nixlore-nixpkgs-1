From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add /etc/ssh/ssh_known_hosts2 to GlobalKnownHostsFile
Date: Mon, 07 Apr 2025 10:13:48 +0000
Message-ID: <394191.c2782811599@nixpkgs.nixlore.dev>
In-Reply-To: <394191@nixpkgs.nixlore.dev>
References: <394191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394191#issuecomment-2782811599
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, there was already discussion there that I missed: https://github.com/NixOS/nixpkgs/pull/146939#issuecomment-975541354 and there was commit 98c3d190b2bc732a211fb417a73b3cad7a33c83a that explicitely removed this path. Sorry! I still think it would be helpful to add an option to add a `known_hosts` file outside of the store though, but maybe not with this path.
