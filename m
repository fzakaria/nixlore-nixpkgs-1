From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxc-container: link to prepare-root when boot.initrd.systemd.enable is on
Date: Fri, 01 Mar 2024 22:51:37 +0000
Message-ID: <290288.c1974039579@nixpkgs.nixlore.dev>
In-Reply-To: <290288@nixpkgs.nixlore.dev>
References: <290288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290288#issuecomment-1974039579
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal of `container` attribute broke `distrobuilder.tests` eval. Proposed the fix as https://github.com/NixOS/nixpkgs/pull/292677
