From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert:3.95 -> 3.96.1
Date: Mon, 08 Jan 2024 11:25:43 +0000
Message-ID: <279572.c1880820965@nixpkgs.nixlore.dev>
In-Reply-To: <279572@nixpkgs.nixlore.dev>
References: <279572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279572#issuecomment-1880820965
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RealHarshThakur I guess this should target staging instead of master?

See here for how to retarget your PR: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging

There is a general explanation about staging vs master here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging the basic idea is that PRs that cause a lot of rebuilds, should go to staging.
