From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: lsfg-vk
Date: Tue, 15 Jul 2025 00:58:20 +0000
Message-ID: <425013.c3071559090@nixpkgs.nixlore.dev>
In-Reply-To: <425013@nixpkgs.nixlore.dev>
References: <425013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425013#issuecomment-3071559090
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default.nix and module.nix from my flake repository should already be mostly reusable for bringing this to nixpkgs.

Only thing that has personally held me off from trying to bring it here is that it is currently getting updates and fixes multiple times a day and there is no proper release of it yet, which I currently make up for by bumping it in my own repo.

Having this on nixpkgs right now would bring some more burden on reviewers if for every significant commit to lsfg-vk a new update PR would be opened here.
