From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Thu, 04 Jul 2024 22:49:09 +0000
Message-ID: <324693.rc1666097061@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.af205ce47a43@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.af205ce47a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1666097061
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix

@0x4A6F: Hi! This package no longer compiles on Xen 4.18. I was planning to add the full Qubes utility suite later on. Is it alright to set this as broken for now, or would you prefer to try and update `pkgs.qubes-core-vchan-xen` before merging this Xen update?
