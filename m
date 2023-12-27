From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: start killing all the per-extension options
Date: Wed, 27 Dec 2023 09:06:45 +0000
Message-ID: <262623.c1870098342@nixpkgs.nixlore.dev>
In-Reply-To: <262623@nixpkgs.nixlore.dev>
References: <262623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262623#issuecomment-1870098342
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can pass it with an override, which is what the module already does internally.

Thanks for the quick reply. I deleted my comment because I was dubious of the practicability of installing FireFox using `nix-env` immediately after posting it. On a second thought, I thought it might be more sensible to install FireFox on host platforms while using `nix-env`.

For the record for whoever is interested in my comment, it was "`nativeMessagingHosts` currently only exists in FireFox's NixOS module. Is there a plan to make it available for `nix-env`?"
