From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Mon, 02 Jun 2025 13:25:06 +0000
Message-ID: <402112.c2930715137@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2930715137
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan I might have misunderstood something, but I thought that this was the argument for why comfyui isn't fit for nixpkgs: 

> the upstream program is very buggy and subject to a great amount of unstable changes, which makes it a poor fit for nixpkgs.

Also, aren't there lots of packages in nixpkgs that call out to arbitrary python code? `pipx` comes to mind.
There are also programs that include RCE-as-a-feature in nixpkgs, like `jupyter`.
It's not secure to host an unauthenticated comfyui server. But is that a reason to bar it from nixpkgs?

IIUC, this is the best reason to not put comfyui in nixpkgs:

> maintaining it will be hard
