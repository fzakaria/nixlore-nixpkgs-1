From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Wed, 21 May 2025 02:56:22 +0000
Message-ID: <400351.c2896412755@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2896412755
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> expect `allowVariants` to be temporary, ideally removed by 25.11

Just now getting to this, I don't think 25.11 would remove it based on this:

> Can we do `allowVariants` for 25.05, and no `allowVariants` for 25.11?

Would it be better to note that it is likely to be dropped after 26.05?

Of course it could be removed after 25.11 but it really depends on the pace of how we can get things through.
