From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add upgrade guide for bumping nix versions
Date: Sun, 22 Sep 2024 16:58:19 +0000
Message-ID: <343731.c2366872990@nixpkgs.nixlore.dev>
In-Reply-To: <343731@nixpkgs.nixlore.dev>
References: <343731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343731#issuecomment-2366872990
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think all NixOS tests include Nix in the VM closure, do they? My understanding is that it was only a relatively small number of tests, like those that exercise the installer and building new configurations.
