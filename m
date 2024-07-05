From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Fri, 05 Jul 2024 07:37:51 +0000
Message-ID: <324693.rc1666447124@nixpkgs.nixlore.dev>
In-Reply-To: <324693.rc1666097061@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.rc1666097061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1666447124
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix

There is interest from the upstream Qubes OS developers in switching their dom0 from Fedora to NixOS. This Xen update is the beginning of that, and I'll be packaging the Qubes tools soon; at least the domU ones.
