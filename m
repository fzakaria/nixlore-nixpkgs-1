From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sanoid: add missing support for pruning
Date: Fri, 23 Feb 2024 21:32:55 +0000
Message-ID: <279877.c1962020831@nixpkgs.nixlore.dev>
In-Reply-To: <279877@nixpkgs.nixlore.dev>
References: <279877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279877#issuecomment-1962020831
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm, according to the cli option overview, it seems like `--cron` handles both jobs at once.
> 
> https://github.com/jimsalterjrs/sanoid#sanoid-command-line-options
> 
> It could probably be converted to use `--take-snapshots` instead, if there's a benefit to be had from splitting the work into two units

Thanks for the links to the docs, let me take a look. I have no preference on splitting or not. If the `--cron` flag works, all good with me.
