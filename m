From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-insiders: fix downloading correct artifacts
Date: Thu, 30 Jan 2025 02:45:24 +0000
Message-ID: <377798.c2623397211@nixpkgs.nixlore.dev>
In-Reply-To: <377798@nixpkgs.nixlore.dev>
References: <377798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377798#issuecomment-2623397211
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded the darwin insider tarball and looking into `Contents/Resources/app/bin/` it is still named `code`, but since we symlink it as `$out/bin/${executableName}` I think the `mainProgram` part looks good :+1:

https://github.com/NixOS/nixpkgs/blob/e227f2cc219aeaa65c5df6f02f87f23183544746/pkgs/applications/editors/vscode/generic.nix#L242

https://github.com/user-attachments/assets/bf1603d7-ee85-4b46-bcaa-fb1b1194295c
