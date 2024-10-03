From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Fix shellcheck issues
Date: Thu, 03 Oct 2024 16:03:33 +0000
Message-ID: <346131.c2391790436@nixpkgs.nixlore.dev>
In-Reply-To: <346131@nixpkgs.nixlore.dev>
References: <346131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346131#issuecomment-2391790436
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only container test failing now is containers-restart_networking, but that one also fails on master.
