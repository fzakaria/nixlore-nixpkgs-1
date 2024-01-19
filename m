From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sanoid: add missing support for pruning
Date: Fri, 19 Jan 2024 04:25:07 +0000
Message-ID: <279877.c1899748380@nixpkgs.nixlore.dev>
In-Reply-To: <279877@nixpkgs.nixlore.dev>
References: <279877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279877#issuecomment-1899748380
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, according to the cli option overview, it seems like `--cron` handles both jobs at once.

https://github.com/jimsalterjrs/sanoid#sanoid-command-line-options

It could probably be converted to use `--take-snapshots` instead, if there's a benefit to be had from splitting the work into two units
