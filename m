From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Tue, 06 May 2025 21:10:42 +0000
Message-ID: <404663.c2855993784@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2855993784
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "apparently open source, but everything is inside blobs"
Meme
![Image](https://github.com/user-attachments/assets/65fb659e-9131-4c30-b311-58733ab0f7ce)

> How did they even end up this way?

Most plausible theory I've seen: ensuring some reproducability (no sudden breakages out of nowhere) without wanting to touch any proper build system

For anyone curious: Made a custom NixOS ISO with additional tooling preinstalled, notably other disto package managers and/or bootstrapping tools as well as other useful tools, nix-index-database and `comma`
