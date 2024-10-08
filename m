From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed-vr: rename to immersed
Date: Tue, 08 Oct 2024 18:47:08 +0000
Message-ID: <341266.rc1792353851@nixpkgs.nixlore.dev>
In-Reply-To: <341266.rc1759695211@nixpkgs.nixlore.dev>
References: <341266@nixpkgs.nixlore.dev> <341266.rc1759695211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341266#discussion_r1792353851
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix

> This file defines some renaming/removing options for backwards compatibility
>
> It should ONLY be used when the relevant module can't define these imports
> itself, such as when the module was removed completely.
> See https://github.com/NixOS/nixpkgs/pull/61570 for explanation

A rename has been added in the renamed module: https://github.com/NixOS/nixpkgs/pull/341266/files#diff-ca2d952d1105185448a29a0e039dd2b09b8a33a22c4b3e4a733afa56967b588aR12-R23
