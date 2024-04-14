From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: rework fixup phase
Date: Sun, 14 Apr 2024 05:26:51 +0000
Message-ID: <303176.c2053910614@nixpkgs.nixlore.dev>
In-Reply-To: <303176@nixpkgs.nixlore.dev>
References: <303176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303176#issuecomment-2053910614
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit broke `lua*.tests.checkSetupHook` (and `knot-resolver`); mentioned also in https://github.com/NixOS/nixpkgs/pull/300905#issuecomment-2053908262
