From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "python311Packages.asn1crypto: 1.5.1 -> 1.5.1-unstable-2023.11.03"
Date: Mon, 19 Feb 2024 20:25:24 +0000
Message-ID: <288221.c1953119359@nixpkgs.nixlore.dev>
In-Reply-To: <288221@nixpkgs.nixlore.dev>
References: <288221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288221#issuecomment-1953119359
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this revert broke the build of `python312Packages.asn1crypto`, e.g. see https://hydra.nixos.org/build/249591907/nixlog/1/tail
