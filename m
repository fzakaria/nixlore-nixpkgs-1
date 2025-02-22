From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Sat, 22 Feb 2025 11:04:54 +0000
Message-ID: <288644.c2676148810@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2676148810
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Looks like hydra basically only sucessfully built `zluda` once after it was merged, and has been [broken ever since](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.zluda.x86_64-linux/all?page=2).

Not sure what the proper way to handle this is, but I'm guessing I should probably open a PR to mark this as broken right?
