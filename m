From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli: move to by-name, nixfmt
Date: Wed, 10 Jul 2024 05:34:50 +0000
Message-ID: <325950.c2219601070@nixpkgs.nixlore.dev>
In-Reply-To: <325950@nixpkgs.nixlore.dev>
References: <325950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325950#issuecomment-2219601070
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK it's currently not encouraged to manually format with the new formatter.

Message from the [Nix Formatting matrix room yesterday](https://matrix.to/#/!JHmxsrPoybcbBVDSjm:numtide.com/$HYfZLjTMt_WVGDpaycC_-wTYYzKD8dcqcZveECRLkWU?via=nixos.org&via=matrix.org&via=nixos.dev): 
>  I think the cost of people trying to manually format things everywhere is larger than ...

If you insist on formatting anyway, the formatting commit should be added to `.git-blame-ignore-revs`. See https://github.com/NixOS/nixpkgs/pull/322537 for the treewide formatting effort.

Moving to by-name looks good to me.
