From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.25.4 -> 2.22.3
Date: Wed, 13 Mar 2024 21:43:02 +0000
Message-ID: <295098.rc1523950906@nixpkgs.nixlore.dev>
In-Reply-To: <295098.rc1523267424@nixpkgs.nixlore.dev>
References: <295098@nixpkgs.nixlore.dev> <295098.rc1523267424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295098#discussion_r1523950906
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
> @@ -1,136 +1,115 @@
> [...]
> -      "$PWD/dist/extension.js"
> -
> -    # Fix reference to uname
> -    sed -i \
> -      -E -e 's_uname -m_${coreutils}/bin/uname -m_g' \
> -      "$PWD/dist/extension.js"
> +  postPatch =
> +    ''

Fixed!
