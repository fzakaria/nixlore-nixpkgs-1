From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.manubulon-snmp-plugins: use versionCheckHook
Date: Mon, 20 Jan 2025 13:04:17 +0000
Message-ID: <361091.c2602377735@nixpkgs.nixlore.dev>
In-Reply-To: <361091@nixpkgs.nixlore.dev>
References: <361091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361091#issuecomment-2602377735
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah, matches https://hydra.nixos.org/build/285090417

I can't seem to reproduce that error building locally. I've rebased off of latest. Does the error still occur? I don't think that issue is related to the changes here. It looks like a dependency issue.
