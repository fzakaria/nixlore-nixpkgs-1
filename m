From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: read memory from envvar
Date: Fri, 10 May 2024 19:55:21 +0000
Message-ID: <303891.c2105190526@nixpkgs.nixlore.dev>
In-Reply-To: <303891@nixpkgs.nixlore.dev>
References: <303891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303891#issuecomment-2105190526
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair, to be honest I think doing bare `SBCL_...` has only cosmetic benefits, while doing `NIX_SBCL_...` has the benefit of making it clear to anyone maintaining relevant infra that this will only work for SBCL built with Nix. If I imagine finding e.g. `CLOJURE_MEM_SIZE` in some config , I'd be annoyed to later find out it's Nix only.
