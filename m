From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-10-15
Date: Mon, 28 Oct 2024 09:45:10 +0000
Message-ID: <348827.c2441081863@nixpkgs.nixlore.dev>
In-Reply-To: <348827@nixpkgs.nixlore.dev>
References: <348827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348827#issuecomment-2441081863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] installer tests have insufficient dependencies again, e.g. `nixosTests.installer.simpleUefiSystemdBoot` :
  https://hydra.nixos.org/build/276424361
  https://github.com/NixOS/nixpkgs/pull/352491
