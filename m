From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: open-webui functions do not work if they require any deps outside of what the core app provides
Date: Wed, 06 Aug 2025 20:04:03 +0000
Message-ID: <422030.c3161429877@nixpkgs.nixlore.dev>
In-Reply-To: <422030@nixpkgs.nixlore.dev>
References: <422030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422030#issuecomment-3161429877
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me, yeah

You also need to remove the dependencies from the open-webui function, so it doesn't try to invoke pip
