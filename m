From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests: drop LegacyStartCommand
Date: Mon, 26 Feb 2024 12:36:34 +0000
Message-ID: <291544.c1964050189@nixpkgs.nixlore.dev>
In-Reply-To: <291544@nixpkgs.nixlore.dev>
References: <291544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291544#issuecomment-1964050189
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the churn, I missed the leading comma in https://github.com/NixOS/nixpkgs/pull/284874/commits/f6fc51dc9ffa06e8a6f939e7ab52392824cbd79b#diff-282053126a46a4b207a8b94587e595c7be8ded0fb79a5d8f42d4abe28bb66c13L160 🤦 

I’ll review this, as I do agree that we should discourage `-bios` here anyway, but I’m also happy to just fix this patch if that’s preferred.
