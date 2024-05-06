From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting with bcachefs compression on is broken
Date: Mon, 06 May 2024 05:44:45 +0000
Message-ID: <309388.c2095234960@nixpkgs.nixlore.dev>
In-Reply-To: <309388@nixpkgs.nixlore.dev>
References: <309388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309388#issuecomment-2095234960
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few tests I would like you to run, does it work using the latest commit from this https://github.com/koverstreet/bcachefs-tools 

It has a flake, so you can use `bcachefs-tools.packages.x86_64-linux.bcachefs` after adding the flake in your flake.nix.
If it works, I'd like you to test the `v1.7.0` branch.
