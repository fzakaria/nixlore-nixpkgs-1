From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring Yazi through Home Manager
Date: Thu, 23 Nov 2023 22:00:58 +0000
Message-ID: <269489.c1824956092@nixpkgs.nixlore.dev>
In-Reply-To: <269489@nixpkgs.nixlore.dev>
References: <269489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269489#issuecomment-1824956092
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a `home-manager` issue, not a `nixpkgs` issue, there is nothing that can be changed in this repo to resolve your issue. Please submit an issue to https://github.com/nix-community/home-manager/issues.

To add to the issue at hand, this is because home-manager's yazi module is using old nushell bindings (as stated by the error message).
