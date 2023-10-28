From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.27.1 -> 1.27.7 [ backport 23.05 ]
Date: Sat, 28 Oct 2023 19:53:02 +0000
Message-ID: <263966.c1783908729@nixpkgs.nixlore.dev>
In-Reply-To: <263966@nixpkgs.nixlore.dev>
References: <263966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263966#issuecomment-1783908729
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears 1.29 will be coming out [Dec 5](https://github.com/kubernetes/sig-release/tree/master/releases/release-1.29) and the supported upgrade policy is between [one minor version](https://kubernetes.io/releases/version-skew-policy/).  NixOS 23.11 should be out before then with 1.28.x.  I was wondering if there is any Nix policy on how this will work between stable/unstable.  I did not see anything in the forum.  Sorry for polluting the SCM :)
