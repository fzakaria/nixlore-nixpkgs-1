From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-{unwrapped,desktop}: 4.2.3 -> 4.3.0
Date: Tue, 11 Feb 2025 19:13:43 +0000
Message-ID: <381087.rc1951451792@nixpkgs.nixlore.dev>
In-Reply-To: <381087.patch.7b58efdeb98c@nixpkgs.nixlore.dev>
References: <381087@nixpkgs.nixlore.dev> <381087.patch.7b58efdeb98c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381087#discussion_r1951451792
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
> @@ -14,26 +13,30 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-yNGzgkZXz/VroGGnZFqo5n2v3cE6/tvpQv5U4p27row=";
> +    hash = "sha256-qmgQV5WRb1rFFPIWiI4tLC+CB264y4/qQS5kDwQOaCk=";
>    };
>  
>    sourceRoot = "${src.name}/src-tauri";
>  
> +  # Temporary hack: https://github.com/cinnyapp/cinny-desktop/issues/415

Should be unnecessary in v4.3.1 if https://github.com/cinnyapp/cinny-desktop/pull/417 works, should test if patch file is unnecessary
