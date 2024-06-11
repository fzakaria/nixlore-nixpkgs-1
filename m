From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 16:27:32 +0000
Message-ID: <318673.rc1635172800@nixpkgs.nixlore.dev>
In-Reply-To: <318673.rc1635148224@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.rc1635148224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1635172800
X-GitHub-Login: inclyc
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

> meta.description should fit on a single line without being to long to fit in on search.nixos.org

These are copied from previous nixpkgs version. https://github.com/NixOS/nixpkgs/blob/1032df05d070c7102304f71930b39c505ea226d6/pkgs/applications/editors/vscode/vscode.nix#L86

Should I update this then?
