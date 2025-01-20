From: "Mansindam" <Mansindam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libSDL3
Date: Mon, 20 Jan 2025 15:06:58 +0000
Message-ID: <324694.c2602660088@nixpkgs.nixlore.dev>
In-Reply-To: <324694@nixpkgs.nixlore.dev>
References: <324694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324694#issuecomment-2602660088
X-GitHub-Login: Mansindam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

💯 Finally some progress, but I would appreciate not being flatly ignored:

The GPU api doesn't work, SDL_CreateGPUDevice() needs some capabilities: at a minimum `[vulkan-loader]` in the dlopenPropagatedBuildInputs
