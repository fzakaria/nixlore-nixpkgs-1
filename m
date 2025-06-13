From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: implement --transfer-mode flag
Date: Fri, 13 Jun 2025 12:03:56 +0000
Message-ID: <404789.c2970180566@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789#issuecomment-2970180566
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some changes for activation do be done inside the bastion. There are some limitations, the major one is that `--ask-sudo-password` will not work and this mode will assume that the `bastion` has either root access or password-less sudo. The code is also completely untested.

CC @ettom for testing.
