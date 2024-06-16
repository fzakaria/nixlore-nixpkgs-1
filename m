From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Sun, 16 Jun 2024 13:59:11 +0000
Message-ID: <318673.rc1641871245@nixpkgs.nixlore.dev>
In-Reply-To: <318673.rc1635161882@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.rc1635161882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1641871245
X-GitHub-Login: Pandapip1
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

I can attest that this does break some extensions. Please override it to make it `vscode` (or at the least, a parameter to override it would be greatly appreciated!)
