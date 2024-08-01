From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sphinx immaterial theme at version 0.11.11
Date: Thu, 01 Aug 2024 14:16:43 +0000
Message-ID: <319350.r2212974825@nixpkgs.nixlore.dev>
In-Reply-To: <319350@nixpkgs.nixlore.dev>
References: <319350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319350#pullrequestreview-2212974825
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Quick question: is `nodejs_18` a dependency that needs to be propagated, does it needs to be present when building a Sphinx project with the immaterial theme?

Also it seems immaterial theme is now at v0.12.2, could you update it?

---

Result of `nixpkgs-review pr 319350` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python311Packages.sphinx-immaterial
- python311Packages.sphinx-immaterial.dist
- python312Packages.sphinx-immaterial
- python312Packages.sphinx-immaterial.dist
