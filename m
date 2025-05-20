From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flashinfer: init at 0.2.5
Date: Tue, 20 May 2025 23:31:58 +0000
Message-ID: <408555.c2896058405@nixpkgs.nixlore.dev>
In-Reply-To: <408555@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555#issuecomment-2896058405
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested locally with cudaCapability `8.9` in my `~/.config/nixpkgs/config.nix`, and `nix-build -A python3Packages.flashinfer`.
