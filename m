From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Fri, 26 Apr 2024 19:01:09 +0000
Message-ID: <291705.c2079966925@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-2079966925
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python311Packages.jaxlib is broken on master: [...] This PR at least fixes it.

Tracking this issue in https://github.com/NixOS/nixpkgs/pull/283480#issuecomment-2079958899. So there are two issues at hand now:
1. Fixing the jaxlib build on master -- not directly in scope for this PR
2. Upgrading jaxlib -- in scope for this PR

I'm still concerned about the breakages mentioned in https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-2058242787 and I don't feel that we should use the breakages initiated elsewhere to justify causing our own breakages in this PR. As long as we can get back to the happy path -- namely jaxlib building and the popular dependencies building -- I am happy to merge.
