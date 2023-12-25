From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.aiohttp-zlib-ng: 0.1.1 -> 0.1.2, python311Packages.cpufeature: init at 0.2.1
Date: Mon, 25 Dec 2023 07:04:01 +0000
Message-ID: <275890.c1868799904@nixpkgs.nixlore.dev>
In-Reply-To: <275890@nixpkgs.nixlore.dev>
References: <275890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275890#issuecomment-1868799904
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As shown on OfBorg already, this is broken on aarch64-linux.  Hydra: https://hydra.nixos.org/build/244719483

That broke home-assistant builds due to dependencies on `aiohttp-zlib-ng`.
