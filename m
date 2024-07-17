From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotool: 1.3 -> 1.5
Date: Wed, 17 Jul 2024 06:54:06 +0000
Message-ID: <326320.c2232562787@nixpkgs.nixlore.dev>
In-Reply-To: <326320@nixpkgs.nixlore.dev>
References: <326320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326320#issuecomment-2232562787
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone wanting to make it work for user, make sure user is in `uinput` group actually.

And enable;
`hardware.uinput.enable = true;`
