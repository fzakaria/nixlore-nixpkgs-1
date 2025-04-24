From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.llvmPackages: document adding a patch
Date: Thu, 24 Apr 2025 11:12:39 +0000
Message-ID: <400854.rc2058139170@nixpkgs.nixlore.dev>
In-Reply-To: <400854.patch.cd0972d3eee4@nixpkgs.nixlore.dev>
References: <400854@nixpkgs.nixlore.dev> <400854.patch.cd0972d3eee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400854#discussion_r2058139170
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
> @@ -64,6 +64,21 @@
>  
>  ## Information on our current patch sets
>  
> +### Adding a patch

Would it make more sense to put this _after_ the information about the current patch sets? Arguably it should be an independent second-level heading.
