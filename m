From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Wed, 29 Apr 2026 20:19:31 +0000
Message-ID: <349734.c4347237544@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-4347237544
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If auto update gets reworked, I would really like to be able to specify a remote GitHub url for the flake reference, and still be able to specify that specific inputs (e.g. nixpkgs) get updated. That isn't really possible right now, and lead me to do this epic monstrosity (which I really hope is not necessary and just because I do not yet understand nix well enough): https://github.com/dwt/home-servers/blob/main/modules/auto-upgrade.nix
