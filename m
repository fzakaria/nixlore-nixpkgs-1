From: "joseph-flinn" <joseph-flinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao-bin: init at 2.0.0
Date: Tue, 03 Sep 2024 14:06:36 +0000
Message-ID: <337814.c2326620549@nixpkgs.nixlore.dev>
In-Reply-To: <337814@nixpkgs.nixlore.dev>
References: <337814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337814#issuecomment-2326620549
X-GitHub-Login: joseph-flinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not build from source.

Great question! PR https://github.com/NixOS/nixpkgs/pull/334485 is open to build OpenBao from source. I ported over the work done for [vault-bin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/vault/vault-bin.nix).

I am currently working on a project with a low-resource `aarch64` SBC that runs out of disk space when building from source. A derivation packaging the pre-built binary solved my issues. I thought I'd make the port available to work towards parity between OpenBao and Vault in the Nix ecosystem.
