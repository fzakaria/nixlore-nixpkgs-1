From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: add system-samba.slice
Date: Wed, 10 Jan 2024 02:49:55 +0000
Message-ID: <279917.c1884107143@nixpkgs.nixlore.dev>
In-Reply-To: <279917@nixpkgs.nixlore.dev>
References: <279917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279917#issuecomment-1884107143
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not too knowledgeable about systemd, but couldn't we transfer the dependencies orderings from `samba.target` to `system-samba.slice` and then deprecate `samba.target`?
A quick search across the Repo shows that only the samba test depends on `samba.target`.
