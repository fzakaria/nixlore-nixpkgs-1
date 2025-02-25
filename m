From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-store: 1.0.0-alpha.5.1 -> 1.0.0-alpha.6
Date: Tue, 25 Feb 2025 17:24:58 +0000
Message-ID: <384755.c2682735689@nixpkgs.nixlore.dev>
In-Reply-To: <384755@nixpkgs.nixlore.dev>
References: <384755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384755#issuecomment-2682735689
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not but it does build. I'm not sure what the issue is but I suspect it is because I'm on Ubuntu 24.04.2 so I'm missing some GL packages in this nixpkg file.

Using libcosmicAppHook should fix it, I can do it in a PR after this gets merged
