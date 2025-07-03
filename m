From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: open-webui functions do not work if they require any deps outside of what the core app provides
Date: Thu, 03 Jul 2025 09:39:38 +0000
Message-ID: <422030.c3031593570@nixpkgs.nixlore.dev>
In-Reply-To: <422030@nixpkgs.nixlore.dev>
References: <422030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422030#issuecomment-3031593570
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I have no clue on how to fix that within NixOS where things are reproducible. From the moment you introduce random commands with pip, this falls out.
