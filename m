From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.11.1 -> 1.12.1
Date: Thu, 12 Sep 2024 01:59:12 +0000
Message-ID: <333147.c2345103183@nixpkgs.nixlore.dev>
In-Reply-To: <333147@nixpkgs.nixlore.dev>
References: <333147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333147#issuecomment-2345103183
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zhaochunqi 

Bug in nixos-search https://github.com/NixOS/nixos-search/issues/748

Darwin builds are in different jobset:

https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-24.05-darwin#tabs-jobs

https://hydra.nixos.org/job/nixpkgs/nixpkgs-24.05-darwin/rbw.aarch64-darwin
