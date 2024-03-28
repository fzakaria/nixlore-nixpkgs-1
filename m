From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.rpyc: disable failing tests
Date: Thu, 28 Mar 2024 08:40:05 +0000
Message-ID: <299691.c2024676500@nixpkgs.nixlore.dev>
In-Reply-To: <299691@nixpkgs.nixlore.dev>
References: <299691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299691#issuecomment-2024676500
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 299691` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist

  10 packages built:

- adenum
- flexget
- flexget.dist
- pwndbg
- pwntools (python311Packages.pwntools)
- pwntools.dist (python311Packages.pwntools.dist)
- python311Packages.rpyc
- python311Packages.rpyc.dist
- python312Packages.rpyc
- python312Packages.rpyc.dist
