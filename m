From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erofs-utils upgrade to 1.8
Date: Sun, 18 Aug 2024 12:42:55 +0000
Message-ID: <334894.c2295248598@nixpkgs.nixlore.dev>
In-Reply-To: <334894@nixpkgs.nixlore.dev>
References: <334894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334894#issuecomment-2295248598
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update makes `nixosTests.gitlab` hang, which blocks the `nixos-unstable` channel.  It's perfectly reproducible and cross-platform; log e.g. https://hydra.nixos.org/build/269883391/nixlog/20/tail

/cc this test's maintainers: @globin, @yayayayaka.
