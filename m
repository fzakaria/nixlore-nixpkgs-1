From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Fri, 26 Jul 2024 07:35:07 +0000
Message-ID: <328582.c2252150992@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#issuecomment-2252150992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the release-cross jobs can't be scheduled:
https://hydra.nixos.org/eval/1807846#tabs-new
(it's not blocking anything really, just pointless jobs on Hydra)

EDIT: at a glance I believe they require a `x86_64-freebsd` system &ndash; these certainly did appear [in queue](https://hydra.nixos.org/queue_summary) now.
