From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option `boot.tmp.cleanOnBoot` results in syslog entry `Duplicate line for path "/tmp"`
Date: Thu, 16 Nov 2023 11:11:39 +0000
Message-ID: <267857.c1814238422@nixpkgs.nixlore.dev>
In-Reply-To: <267857@nixpkgs.nixlore.dev>
References: <267857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267857#issuecomment-1814238422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The duplicate is coming from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd/tmpfiles.nix#L183

I don't have a good idea how to solve this easily
