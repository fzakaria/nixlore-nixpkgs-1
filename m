From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama fails to detect amd gpu
Date: Mon, 01 Jul 2024 12:37:32 +0000
Message-ID: <308206.c2200033925@nixpkgs.nixlore.dev>
In-Reply-To: <308206@nixpkgs.nixlore.dev>
References: <308206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308206#issuecomment-2200033925
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rjpcasalino you can now use `services.ollama.rocmOverrideGfx`
