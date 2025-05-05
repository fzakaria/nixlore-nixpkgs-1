From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: include sshd-auth binary in initrd
Date: Mon, 05 May 2025 15:24:38 +0000
Message-ID: <404396.c2851360376@nixpkgs.nixlore.dev>
In-Reply-To: <404396@nixpkgs.nixlore.dev>
References: <404396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404396#issuecomment-2851360376
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests passed on the previous commit (on x86_64-linux). I changed the order of the options once again to have a consistent ordering of sshd-session vs sshd-auth.
