From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Thu, 04 Jul 2024 17:24:30 +0000
Message-ID: <293452.c2209379224@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-2209379224
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica `oldAttrs` here is `prevAttrs` not `finalAttrs`
https://nixos.org/manual/nixpkgs/stable/#sec-pkg-overrideAttrs
