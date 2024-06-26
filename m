From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: add `loadModels` config option
Date: Wed, 26 Jun 2024 19:09:11 +0000
Message-ID: <313606.c2192448578@nixpkgs.nixlore.dev>
In-Reply-To: <313606@nixpkgs.nixlore.dev>
References: <313606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313606#issuecomment-2192448578
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't think it'll be a problem in practice. Most of the module's options can't be automatically tested properly, or at all (not even `acceleration`, since the vms don't have gpu passthrough, as far as I know).
