From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: actually fix, clean up a little bit
Date: Tue, 30 Jul 2024 11:31:33 +0000
Message-ID: <331038.c2258131288@nixpkgs.nixlore.dev>
In-Reply-To: <331038@nixpkgs.nixlore.dev>
References: <331038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331038#issuecomment-2258131288
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opts` was a list of strings and lists intermixed, which worked with `toString` because Nix, and didn't work with `concatStringsSep` because I somehow tested it wrong.
