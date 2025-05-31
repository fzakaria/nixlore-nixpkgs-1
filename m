From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 31 May 2025 11:19:09 +0000
Message-ID: <402112.c2924991583@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2924991583
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@daniel-fahey 

> and security (e.g. planning for users using malicious [custom nodes](https://labs.snyk.io/resources/hacking-comfyui-through-custom-nodes/)) come to mind.

My nixos module runs as a dynamic user to address this specifically, copying largely from the ollama module in nixpkgs

https://github.com/nixified-ai/flake/blob/master/flake-modules/projects/comfyui/module.nix#L198
