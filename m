From: "tretinha" <tretinha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bashtop v0.9.25
Date: Wed, 01 Nov 2023 22:22:37 +0000
Message-ID: <264894.rc1379389908@nixpkgs.nixlore.dev>
In-Reply-To: <264894.rc1379378161@nixpkgs.nixlore.dev>
References: <264894@nixpkgs.nixlore.dev> <264894.rc1379378161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264894#discussion_r1379389908
X-GitHub-Login: tretinha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bashtop/default.nix b/pkgs/tools/system/bashtop/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.tretinha ];
> +  };
> +
> +  installFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  src = fetchFromGitHub {

Hey, thank you for your review.

EDIT: removed part where I said I would open another PR, I just rebased it to fix the issues.
