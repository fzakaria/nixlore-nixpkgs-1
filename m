From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claws-mail: missing icons
Date: Thu, 16 May 2024 06:48:20 +0000
Message-ID: <312138.c2114184036@nixpkgs.nixlore.dev>
In-Reply-To: <312138@nixpkgs.nixlore.dev>
References: <312138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312138#issuecomment-2114184036
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hydra-bisected this, and it seems to have happened between https://hydra.nixos.org/build/257121810 (69ee1d82f1fa4c70a3dc9a64111e7eef3b8e4527) and https://hydra.nixos.org/build/258317387 (5fd8536a9a5932d4ae8de52b7dc08d92041237fc). There's a staging merge in the middle of course...
