From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 10:39:03 +0000
Message-ID: <262686.c1774058387@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1774058387
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be related to https://github.com/NixOS/nixpkgs/pull/83392, that @Ma27 commented on the original PR but I couldn't find a way to reproduce.

I imagine this problem may only happen when systemd itself is updated. Could you confirm that this issue happens in every update or just big ones @duament ?
