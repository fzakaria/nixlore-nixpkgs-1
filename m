From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: do not default to sqlite
Date: Wed, 13 Nov 2024 10:36:13 +0000
Message-ID: <355606.c2473132902@nixpkgs.nixlore.dev>
In-Reply-To: <355606@nixpkgs.nixlore.dev>
References: <355606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355606#issuecomment-2473132902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to change more than https://github.com/NixOS/nixpkgs/blob/76612b17c0ce71689921ca12d9ffdc9c23ce40b2/nixos/modules/services/web-apps/nextcloud.nix#L420 to pgsql? Probably enable postgresql itself?
