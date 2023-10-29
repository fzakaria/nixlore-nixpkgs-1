From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: phpExtensions.php-systemd
Date: Sun, 29 Oct 2023 00:20:21 +0000
Message-ID: <262142.c1783950701@nixpkgs.nixlore.dev>
In-Reply-To: <262142@nixpkgs.nixlore.dev>
References: <262142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262142#issuecomment-1783950701
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check out the option description: https://github.com/NixOS/nixpkgs/blob/fac16fbfae144461f41accc3455682e052e6ce49/nixos/modules/services/web-apps/nextcloud.nix#L179-L186

I haven't tested this myself, but configuring `services.nextcloud.phpExtraExtensions` might help.
