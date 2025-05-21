From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Wed, 21 May 2025 06:04:26 +0000
Message-ID: <409010.c2896707669@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-2896707669
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To quote https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2896703942 which is relevant here:

> Also, philosophically, I disagree with [#409010 (comment)](https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-2894259994) and [#409010 (comment)](https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-2895051455). The fact that CDNs are common in 2025 is not an argument for making Nixpkgs less resilient to censorship and networking issues. IMHO, with CDNs and GitHub centralization we should be adding more mirrors and implement the ability to specify alternative non-GitHub `src`s for `fetchFromGitHub`, when such things are available. Which, for many projects, they are.
> 
> The fact that several companies can single-handedly prevent you from updating your machines does not seem that nice of a thing to me.
