From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: fix submodule clone
Date: Mon, 03 Jun 2024 21:18:57 +0000
Message-ID: <316878.c2146141774@nixpkgs.nixlore.dev>
In-Reply-To: <316878@nixpkgs.nixlore.dev>
References: <316878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316878#issuecomment-2146141774
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took some time into actually re-familiarizing myself with the derivation, then fixed the build so we use `gnu-efi` from Nixpkgs to build the EFI outputs. See #317030.
