From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: 21.0.5+11 -> 21.0.6+7
Date: Mon, 31 Mar 2025 09:20:56 +0000
Message-ID: <379073.c2765652975@nixpkgs.nixlore.dev>
In-Reply-To: <379073@nixpkgs.nixlore.dev>
References: <379073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379073#issuecomment-2765652975
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre I apologize for not providing the full context earlier. When I created the PR, nixpkgs-update did not support darwin-aarch64 [(see issue)](https://github.com/nix-community/nixpkgs-update/issues/390). Since I'm not very knowledgeable about Nix and Haskell, I opted for a simpler approach and created a [GitHub Action](https://github.com/augustomelo/nixpkgs-update-action) to generate a [PR](https://github.com/augustomelo/nixpkgs-update-action/actions/runs/13108953740/job/36568537938) on my fork. I'm unsure if this was the best approach. Should I have created an issue in nixpkgs-update instead?
