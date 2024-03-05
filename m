From: "illia-bobyr" <illia-bobyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: Construct derivation on unsupported systems
Date: Tue, 05 Mar 2024 07:36:59 +0000
Message-ID: <293422.c1978127966@nixpkgs.nixlore.dev>
In-Reply-To: <293422@nixpkgs.nixlore.dev>
References: <293422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293422#issuecomment-1978127966
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that this part of `mkDerivation` is responsible for showing a nice error message on unsupported platforms: https://github.com/NixOS/nixpkgs/blob/e189c16f695f9be4fbc58491ac835c6aaf681de0/pkgs/stdenv/generic/check-meta.nix#L484-L501
