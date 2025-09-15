From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Mon, 15 Sep 2025 19:05:24 +0000
Message-ID: <394136.c3293533856@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#issuecomment-3293533856
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that mean that agenix doesn't have a way to template secrets? The other variant (sops-nix) allows to do

No, unfortunately it does not.

I still think this new option is useful regardless. All it does is expose already existing, already implemented functionality to the user for adding their own secrets to the Nextcloud config without constantly rewriting a single secret JSON file (yes sops-nix may template this for you, but not everyone uses sops-nix).
