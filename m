From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: run systemd-run with / as the working directory
Date: Thu, 12 Jun 2025 13:44:46 +0000
Message-ID: <416132.c2966790760@nixpkgs.nixlore.dev>
In-Reply-To: <416132@nixpkgs.nixlore.dev>
References: <416132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416132#issuecomment-2966790760
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but not sure if we should backport or not. Will trust @r-vdp’s judgement :)

It is already the behavior of `nixos-rebuild` so I think we should backport.
