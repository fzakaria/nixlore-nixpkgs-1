From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next: init at 0.90.4
Date: Mon, 18 Nov 2024 08:23:06 +0000
Message-ID: <348144.c2482249074@nixpkgs.nixlore.dev>
In-Reply-To: <348144@nixpkgs.nixlore.dev>
References: <348144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348144#issuecomment-2482249074
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package using nixpkgs' electron instead: https://github.com/FliegendeWurst/nixpkgs/blob/trilium-next/pkgs/applications/office/trilium-next/desktop.nix

... but for some reason, locale data is missing:

![Screenshot_20241118_092017](https://github.com/user-attachments/assets/ce0c6df6-ecc6-45b8-830f-3a0fe4741979)

@eliandoran do you know how this could be fixed? Do I need to add some more flags to my electron invocation?
