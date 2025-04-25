From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: unstable-2024-12-18 -> 0.1.1
Date: Fri, 25 Apr 2025 07:59:23 +0000
Message-ID: <401090.rc2059754242@nixpkgs.nixlore.dev>
In-Reply-To: <401090.rc2059377251@nixpkgs.nixlore.dev>
References: <401090@nixpkgs.nixlore.dev> <401090.rc2059377251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401090#discussion_r2059754242
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
> @@ -19,32 +20,42 @@
> [...]
> +    magika
>      mammoth
>      markdownify
>      numpy
>      openai
>      openpyxl
> +    olefile
> +    pandas

removed duplicate `pandas`
