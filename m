From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 16:08:10 +0000
Message-ID: <318673.rc1635148224@nixpkgs.nixlore.dev>
In-Reply-To: <318673.patch.e7742c71adeb@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.patch.e7742c71adeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1635148224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/common.nix b/pkgs/applications/editors/vscode/common.nix
> @@ -0,0 +1,78 @@
> [...]
> +    ];
> +    mimeTypes = [ "x-scheme-handler/vs${executableName}" ];
> +    keywords = [ "vscode" ];
> +    noDisplay = true;
> +  };
> +
> +  meta = {
> +    description = ''

meta.description should fit on a single line without being to long to fit in on search.nixos.org
