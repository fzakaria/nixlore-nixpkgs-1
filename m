From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 01:05:04 +0000
Message-ID: <328713.c2241364323@nixpkgs.nixlore.dev>
In-Reply-To: <328713@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#issuecomment-2241364323
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, it wants the AMDGPU Pro drivers

I'm not sure about that. I've never needed them before. Have you tested the ollama service without your changes to ensure that you have a working setup? It's possible that your gpu isn't supported by rocm, and you'll need to set `rocmOverrideGfx` to allow it to work.

Maybe try `rocmOverrideGfx = "10.3.0";`.
