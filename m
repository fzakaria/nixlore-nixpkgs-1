From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Wed, 05 Jun 2024 13:55:00 +0000
Message-ID: <314395.c2150038406@nixpkgs.nixlore.dev>
In-Reply-To: <314395@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#issuecomment-2150038406
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay in reviewing this. My availability has been quite limited lately.

We should document **when** to do package removal. Whenever a package goes EOL at upstream. And the dates are fixed for Kubernetes, and we can provide the dates in advance.

https://kubernetes.io/releases/patch-releases/#support-period

I'd rather have this PR merged sooner rather than later just to move docs out of wiki.
I've briefly looked into it, and I didn't see anything critical.
I'd favor iteration over perfectionism. If some fix is necessary, we can do it another in PR.
