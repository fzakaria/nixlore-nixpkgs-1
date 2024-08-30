From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Fri, 30 Aug 2024 23:52:06 +0000
Message-ID: <328544.c2322607757@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#issuecomment-2322607757
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needless to say I'm not happy with the current way `yarn pack` is used.

But also, using `npm pack` for a yarn project has the potential to cause similar problems to what happens now with `npm prune`, unwanted attempts to use the network.

But with `pack` this problem could be even worse since there's no way to opt-out of using it, we need some way to copy the project files.
