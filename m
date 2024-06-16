From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Sun, 16 Jun 2024 15:22:14 +0000
Message-ID: <320288.r2121497061@nixpkgs.nixlore.dev>
In-Reply-To: <320288@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#pullrequestreview-2121497061
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is better to use [assetions](https://nixos.org/manual/nixos/unstable/#sec-assertions-assetions) than `mkIf`.
