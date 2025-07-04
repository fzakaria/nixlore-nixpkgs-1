From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: disable aarch64-linux failing test
Date: Fri, 04 Jul 2025 20:15:51 +0000
Message-ID: <422352.c3037183929@nixpkgs.nixlore.dev>
In-Reply-To: <422352@nixpkgs.nixlore.dev>
References: <422352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422352#issuecomment-3037183929
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with this the aarch64 build needed a few manual retries:
https://hydra.nixos.org/build/301760015#tabs-buildsteps
