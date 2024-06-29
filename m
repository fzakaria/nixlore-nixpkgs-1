From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sat, 29 Jun 2024 08:08:46 +0000
Message-ID: <323249.c2198041944@nixpkgs.nixlore.dev>
In-Reply-To: <323249@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#issuecomment-2198041944
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to update `services.ollama.package` perhaps?
