From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImageMagick: use same version as main imagemagick package
Date: Thu, 09 Jan 2025 09:53:34 +0000
Message-ID: <372231.c2579635453@nixpkgs.nixlore.dev>
In-Reply-To: <372231@nixpkgs.nixlore.dev>
References: <372231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372231#issuecomment-2579635453
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rhys-T may say more, but I expect that by copying the source from read-only Nix store (instead of unpacking it from tar), we have to add the write permission for the build to succeed.
