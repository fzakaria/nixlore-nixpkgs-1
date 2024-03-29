From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Fri, 29 Mar 2024 07:21:08 +0000
Message-ID: <286822.c2026798374@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-2026798374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that some builds broke because of this PR (succeed when I revert it locally):
  `libpeas2` https://hydra.nixos.org/build/254049435/nixlog/3/tail
  `knot-resolver` https://hydra.nixos.org/build/254409026/nixlog/2/tail
  
_I haven't investigated why, so far._
/cc staging-next PR #298548
