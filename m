From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtaudio_6: init at 6.0.1
Date: Mon, 29 Apr 2024 17:54:11 +0000
Message-ID: <306946.r2029178394@nixpkgs.nixlore.dev>
In-Reply-To: <306946@nixpkgs.nixlore.dev>
References: <306946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306946#pullrequestreview-2029178394
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

One commit = one logical change. I'd say the commits are fine as-is.

> This is `bambootracker-qt6` specific, and already failing on Hydra: https://hydra.nixos.org/eval/1805974?filter=bambootracker&compare=1805969. Do you think fixing that here would be relevant enough, to show that `rtaudio_6` works everywhere? Otherwise I'd handle this along with any other failures of my packages during ZHF.

I see, if it's already failing then there's no net downsides to merging as-is. Didn't notice the multiple variants, bambootracker itself appears to build fine; nor did I know about the `validatePkgConfig` hook, that's more reassuring with that added :+1:

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
