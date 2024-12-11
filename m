From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama service missing device for cuda compatibilit on wsl-nixos
Date: Wed, 11 Dec 2024 20:14:46 +0000
Message-ID: <363357.c2537020202@nixpkgs.nixlore.dev>
In-Reply-To: <363357@nixpkgs.nixlore.dev>
References: <363357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363357#issuecomment-2537020202
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlikely to cause issues. If added should have a comment, that this is necessary for running under WSL, since /dev/dxg is a WSL-specific device.
