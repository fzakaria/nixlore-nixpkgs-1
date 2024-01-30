From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkosi: 20.1 -> 20.2
Date: Tue, 30 Jan 2024 12:32:32 +0000
Message-ID: <283108.c1916746213@nixpkgs.nixlore.dev>
In-Reply-To: <283108@nixpkgs.nixlore.dev>
References: <283108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283108#issuecomment-1916746213
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! Could you also apply this patch: https://github.com/systemd/mkosi/pull/2315 ?

It seems to fix the `mkosi-chroot` command during an `mkosi` build on NixOS, since NixOS is technically an "unmerged-usr" distribution.
