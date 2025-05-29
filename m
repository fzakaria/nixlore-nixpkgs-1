From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: remove zlib reference
Date: Thu, 29 May 2025 03:00:04 +0000
Message-ID: <410479.c2918098167@nixpkgs.nixlore.dev>
In-Reply-To: <410479@nixpkgs.nixlore.dev>
References: <410479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410479#issuecomment-2918098167
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normal Nix reference scanning. Basically if you output the nixpkgs source in a derivation, which we do in a few places, it would pick up a dependency on zlib, because zlib is in stdenv and refscanning doesn't know what a comment is.
