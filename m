From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frr: adapt to frr-9
Date: Tue, 16 Apr 2024 13:05:02 +0000
Message-ID: <274425.r2003580382@nixpkgs.nixlore.dev>
In-Reply-To: <274425@nixpkgs.nixlore.dev>
References: <274425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274425#pullrequestreview-2003580382
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

As NixOS currently generates frr daemon configs into store paths, which are read-only, we can keep separate daemon configs also for frr 10.0. A unified frr.conf would currently only be necessary, if writing to this file should also be supported via e.g. vtysh.

Reviewed-by: thillux <thillux@users.noreply.github.com>
