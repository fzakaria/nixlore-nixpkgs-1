From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Avoid remote mypy executions
Date: Mon, 23 Oct 2023 01:37:52 +0000
Message-ID: <261640.c1774300052@nixpkgs.nixlore.dev>
In-Reply-To: <261640@nixpkgs.nixlore.dev>
References: <261640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261640#issuecomment-1774300052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims this change broke the `simpleUefiSystemdBoot` installer test and therefore blocks the channel.

https://hydra.nixos.org/build/239231445
