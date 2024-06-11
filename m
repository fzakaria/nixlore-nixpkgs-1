From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 16:28:22 +0000
Message-ID: <318673.rc1635173778@nixpkgs.nixlore.dev>
In-Reply-To: <318673.rc1635148872@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.rc1635148872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1635173778
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/common.nix b/pkgs/applications/editors/vscode/common.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  meta = {
> +    description = ''
> +      Open source source code editor developed by Microsoft for Windows,
> +      Linux and macOS
> +    '';
> +    longDescription = ''
> +      Open source source code editor developed by Microsoft for Windows,

Same as above, these words have already presented in nixpkgs before:

https://github.com/NixOS/nixpkgs/blob/1032df05d070c7102304f71930b39c505ea226d6/pkgs/applications/editors/vscode/vscode.nix#L91
