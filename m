From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Tue, 17 Dec 2024 16:13:46 +0000
Message-ID: <359641.c2548911628@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#issuecomment-2548911628
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and resolved the merge conflict (seemingly caused by the recent treewide formatting).

This PR triggers no rebuild or cleanup except for the documentation-related packages, indicating that it works as intended. Do you think we should merge it now?
