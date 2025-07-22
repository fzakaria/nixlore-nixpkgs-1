From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airi: init at 0.7.0
Date: Tue, 22 Jul 2025 06:11:13 +0000
Message-ID: <420632.c3101217998@nixpkgs.nixlore.dev>
In-Reply-To: <420632@nixpkgs.nixlore.dev>
References: <420632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420632#issuecomment-3101217998
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW to build with CUDA and debug you can do `nix --extra-experimental-features "nix-command flakes" build --impure --expr '(import ./. { cudaSupport = true; }).airi.override { debugBuild = true; }'`
