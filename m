From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: way-shell
Date: Wed, 24 Jul 2024 13:28:30 +0000
Message-ID: <329583.c2247938435@nixpkgs.nixlore.dev>
In-Reply-To: <329583@nixpkgs.nixlore.dev>
References: <329583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329583#issuecomment-2247938435
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixup should be unnecessary, that's what `wrapGApps*` is for.
Putting .dev is also unnecessary, the builder will automatically select the correct output

Also it's missing the pre-/post-phase hooks, that can also cause issues.
