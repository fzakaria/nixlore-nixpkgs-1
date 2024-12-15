From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: fixup tpm support
Date: Sun, 15 Dec 2024 18:47:48 +0000
Message-ID: <363705.c2544000396@nixpkgs.nixlore.dev>
In-Reply-To: <363705@nixpkgs.nixlore.dev>
References: <363705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363705#issuecomment-2544000396
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see it referenced in the current nix expression for gnutls, i.e. usage of `tpmSupport` is always conditioned by `.isLinux` or `!.sDarwin` in there.
