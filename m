From: "Pylgos" <Pylgos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: 1.99.3 -> 1.100.1
Date: Tue, 13 May 2025 04:13:41 +0000
Message-ID: <406642.rc2085885691@nixpkgs.nixlore.dev>
In-Reply-To: <406642.rc2085878054@nixpkgs.nixlore.dev>
References: <406642@nixpkgs.nixlore.dev> <406642.rc2085878054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406642#discussion_r2085885691
X-GitHub-Login: Pylgos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -51,6 +52,7 @@
>    sourceExecutableName ? executableName,
>    useVSCodeRipgrep ? false,
>    ripgrep,
> +  hasVsceSign ? false,

Fixed.
