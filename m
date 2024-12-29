From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: don't require network-online.target for multi-user.taget v2
Date: Sun, 29 Dec 2024 01:38:07 +0000
Message-ID: <365809.c2564579427@nixpkgs.nixlore.dev>
In-Reply-To: <365809@nixpkgs.nixlore.dev>
References: <365809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365809#issuecomment-2564579427
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [upstream unit](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/83d99669f53557aeed2934d0687339ba8adf64d1/data/NetworkManager.service.in#L32) `NetworkManager.service` should itself be a dependency of `multi-user.target`.

Looks like you fixed that in https://github.com/NixOS/nixpkgs/pull/368791.
