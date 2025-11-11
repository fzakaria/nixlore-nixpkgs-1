From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: add timeout option for devices
Date: Tue, 11 Nov 2025 10:30:16 +0000
Message-ID: <359882.c3516165168@nixpkgs.nixlore.dev>
In-Reply-To: <359882@nixpkgs.nixlore.dev>
References: <359882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359882#issuecomment-3516165168
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cooked my NixOS laptops' batteries several times due to lack of decryption timeout.

This is an important safety feature which should exist in every OS supporting disk encryption. Windows Bitlocker already does this. (Some OSes may be less affected because the kernel and any userspace power management software are fully loaded at the time the passphrase needs to be entered.)

@dbeecham  @SuperSandro2000 Do your questions still stand?
