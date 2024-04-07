From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use zstd for linux kernel modules
Date: Sun, 07 Apr 2024 07:48:31 +0000
Message-ID: <301536.c2041354970@nixpkgs.nixlore.dev>
In-Reply-To: <301536@nixpkgs.nixlore.dev>
References: <301536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301536#issuecomment-2041354970
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for zstd has already been added to nixpkgs: #107703. All that remain is a similar change for the `MODULE_COMPRESS_XZ` config option: https://github.com/NixOS/nixpkgs/blob/d8489497c31f3b08eea1487466004f1f00c42668/pkgs/os-specific/linux/kernel/common-config.nix#L948
