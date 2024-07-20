From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_22: 22.4.1 -> 22.5.1
Date: Sat, 20 Jul 2024 08:14:49 +0000
Message-ID: <327967.c2241037458@nixpkgs.nixlore.dev>
In-Reply-To: <327967@nixpkgs.nixlore.dev>
References: <327967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327967#issuecomment-2241037458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why `staging`?  As this version isn't the default one, the rebuild amount won't be high (for Hydra.nixos.org at least, by ofBorg as well).
