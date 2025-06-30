From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.05 iteration 1 - 2025-06-20
Date: Mon, 30 Jun 2025 06:08:23 +0000
Message-ID: <418358.c3017917682@nixpkgs.nixlore.dev>
In-Reply-To: <418358@nixpkgs.nixlore.dev>
References: <418358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418358#issuecomment-3017917682
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `kdePackages.qttranslations` on darwin, blocking ~600 builds
  https://hydra.nixos.org/build/300813628/nixlog/1/tail
  Fixed by b00e3c0797e501c212946fe481c2a4ef213899cf
