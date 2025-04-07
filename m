From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 06:20:25 +0000
Message-ID: <396506.c2782143567@nixpkgs.nixlore.dev>
In-Reply-To: <396506@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#issuecomment-2782143567
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests built fine on `x86_64-linux` but are either hanging or failing on `aarch64-linux`.

Here is a first failure log (`autologin-noxwayland`): https://paste.glepage.com/raw/sloth-wolf-pig

cc @RossComputerGuy for your knowledge about Cosmic+NixOS+`aarch64-linux`

EDIT: I have just realized that they are actually marked as broken on this platform.
