From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libSDL3
Date: Mon, 20 Jan 2025 23:34:10 +0000
Message-ID: <324694.c2603361249@nixpkgs.nixlore.dev>
In-Reply-To: <324694@nixpkgs.nixlore.dev>
References: <324694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324694#issuecomment-2603361249
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The GPU api doesn't work, SDL_CreateGPUDevice() needs some capabilities: at a minimum [vulkan-loader] in the dlopenPropagatedBuildInputs

Sorry for missing this. In the future, I'd recommend commenting on the PR itself rather than here, as that is a much better place for this kind of feedback

Edit: Added in https://github.com/NixOS/nixpkgs/pull/375829
