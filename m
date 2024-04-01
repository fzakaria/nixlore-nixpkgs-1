From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.kmonad: unbreak
Date: Mon, 01 Apr 2024 18:08:16 +0000
Message-ID: <300746.c2030270682@nixpkgs.nixlore.dev>
In-Reply-To: <300746@nixpkgs.nixlore.dev>
References: <300746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300746#issuecomment-2030270682
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand this correctly, this is a user facing executable. You might consider enabling separate bin outputs and doing something like `pkgs.kmonad = haskellPackages.kmonad.bin`?
