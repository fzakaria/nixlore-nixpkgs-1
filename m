From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: remove warning about mdadm
Date: Mon, 11 Dec 2023 14:08:03 +0000
Message-ID: <273308.c1850153566@nixpkgs.nixlore.dev>
In-Reply-To: <273308@nixpkgs.nixlore.dev>
References: <273308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273308#issuecomment-1850153566
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this is only for installer images, I think it's fine for it not to be tested beyond the existing installation tests -- <del>Maybe it would even make sense to disable the mdmonitor service completely in addition?</del>

@ofborg test installer.swraid
