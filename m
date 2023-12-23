From: "luengoi" <luengoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=9Cnix-env_--upgrade=E2=80=9D_says_=E2=80=9CUnsupport?= =?utf-8?q?ed_Nix_system:_aarch64-darwin=E2=80=9D?=
Date: Sat, 23 Dec 2023 09:09:52 +0000
Message-ID: <274817.c1868248394@nixpkgs.nixlore.dev>
In-Reply-To: <274817@nixpkgs.nixlore.dev>
References: <274817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274817#issuecomment-1868248394
X-GitHub-Login: luengoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue. I think it occurs during updates but not when installing new packages. I can install packages without any issues but I cannot update them with `nix-env -u`.

@philipmw maybe thats why you didn't experience the problem after reinstalling nix, because you were reinstalling the packages as well instead of updating them.
