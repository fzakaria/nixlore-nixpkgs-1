From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Mon, 23 Sep 2024 12:36:47 +0000
Message-ID: <343184.rc1771321712@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1770742313@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1770742313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1771321712
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    cmake
> +    perl
> +  ];
> +  buildInputs = [

It was removed so perl is needed:

https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1768133477
