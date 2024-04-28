From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tqdm: enable pandas on i686 and risc-v
Date: Sun, 28 Apr 2024 10:05:32 +0000
Message-ID: <307261.c2081419530@nixpkgs.nixlore.dev>
In-Reply-To: <307261@nixpkgs.nixlore.dev>
References: <307261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307261#issuecomment-2081419530
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsi686Linux.python311Packages.tqdm
@ofborg build pkgsCross.riscv64.python311Packages.tqdm
