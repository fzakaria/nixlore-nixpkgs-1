From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Wed, 22 Jan 2025 19:42:35 +0000
Message-ID: <375910.c2608117965@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2608117965
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `services.ollama.environmentVariables.HSA_OVERRIDE_GFX_VERSION = "10.3.0";` to your system configuration. I have a `RX 6800 XT`, so you may need to adjust the GFX version.
