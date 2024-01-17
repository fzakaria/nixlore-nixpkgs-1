From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: build with openexr 3
Date: Wed, 17 Jan 2024 14:07:57 +0000
Message-ID: <279949.c1895885649@nixpkgs.nixlore.dev>
In-Reply-To: <279949@nixpkgs.nixlore.dev>
References: <279949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279949#issuecomment-1895885649
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason why you switch to openexr_3 in the derivations instead of passing that in as the openexr attribute?


Good point, I had no specific reason except being lately used to working on pkgs/by-name/. I changed this to pass the version in all-packages.nix
