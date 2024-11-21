From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] amazon-ssm-agent: 3.3.859.0 -> 3.3.987.0
Date: Thu, 21 Nov 2024 08:04:17 +0000
Message-ID: <352949.c2490322452@nixpkgs.nixlore.dev>
In-Reply-To: <352949@nixpkgs.nixlore.dev>
References: <352949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352949#issuecomment-2490322452
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the normal builds works https://hydra.nixos.org/build/279496367
but the derivation in the closure of Amazon image differs somehow.
