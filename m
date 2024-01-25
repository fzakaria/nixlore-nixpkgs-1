From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Thu, 25 Jan 2024 02:44:19 +0000
Message-ID: <279426.c1909253159@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1909253159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change is not ready. to merge, one criteria is that the resulting binaries / programs work. this is not met.

the bash script:
1. changes the interface to the program
2. is not documented in any way
3. logs into the user home directory unconstrained, which is a bug. and logs into .confitg, also a bug.
