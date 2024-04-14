From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add vulkan-loader
Date: Sun, 14 Apr 2024 02:47:15 +0000
Message-ID: <303880.c2053868624@nixpkgs.nixlore.dev>
In-Reply-To: <303880@nixpkgs.nixlore.dev>
References: <303880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303880#issuecomment-2053868624
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this change also be added to the -unwrapped package? Sorry if I am a bit noobish

no, as prism doesn't need vulkan-loader at build time. for runtime dependencies like these, we use the wrapper
