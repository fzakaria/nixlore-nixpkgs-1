From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 16:39:00 +0000
Message-ID: <318673.rc1635187576@nixpkgs.nixlore.dev>
In-Reply-To: <318673.rc1635161882@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.rc1635161882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1635187576
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode-oss/product.nix b/pkgs/applications/editors/vscode/vscode-oss/product.nix
> @@ -0,0 +1,408 @@
> [...]
> +  win32TunnelServiceMutex = "vscodeoss-tunnelservice";
> +  win32TunnelMutex = "vscodeoss-tunnel";
> +  darwinBundleIdentifier = "com.visualstudio.code.oss";
> +  linuxIconName = "code-oss";
> +  licenseFileName = "LICENSE.txt";
> +  reportIssueUrl = "https://github.com/microsoft/vscode/issues/new";
> +  nodejsRepository = "https://nodejs.org";
> +  urlProtocol = "code-oss";

I don't know what's the meaning of this field actually, basically reading some comments from https://github.com/microsoft/vscode-docs/issues/5215. As per my understanding, it seems to be OK with `code-oss`, right?
