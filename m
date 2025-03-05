From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.19
Date: Wed, 05 Mar 2025 02:28:35 +0000
Message-ID: <378599.rc1980580632@nixpkgs.nixlore.dev>
In-Reply-To: <378599.patch.62b0d3108523@nixpkgs.nixlore.dev>
References: <378599@nixpkgs.nixlore.dev> <378599.patch.62b0d3108523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378599#discussion_r1980580632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    repo = "readest";
> +    tag = "v${version}";
> +    hash = "sha256-zkMCk4bXM1NGeUq6rjl/UVHcWyHPCAUTwqNppH/VxMM=";
> +    fetchSubmodules = true;
> +  };
> +
> +  postUnpack = ''
> +    chmod -R +w .

This looks fishy to me. What was the error you received without this?
