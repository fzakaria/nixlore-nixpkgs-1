From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Mon, 08 Sep 2025 08:42:13 +0000
Message-ID: <402741.c3265215893@nixpkgs.nixlore.dev>
In-Reply-To: <402741@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#issuecomment-3265215893
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in the push:
1. Split the COSMIC ISO config in a separate commit and created a second commit to include the COSMIC ISO in the NixOS release.
2. Given that `cosmic-initial-setup` will be in the NixOS module by default, add a simple "setup done" file to prevent the setup application from starting in the ISO.
