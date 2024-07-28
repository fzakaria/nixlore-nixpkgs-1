From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions: Add various C# extensions
Date: Sun, 28 Jul 2024 14:54:02 +0000
Message-ID: <329948.c2254546239@nixpkgs.nixlore.dev>
In-Reply-To: <329948@nixpkgs.nixlore.dev>
References: <329948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329948#issuecomment-2254546239
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The structure of commits is not right. Each package should be a single commit.
In this case, there should exist no nixfmt commit. Because you are adding a package.

> vscode-extensions.publisher.name-of-extension: xxxxx

Follow this format. We should be able to build using: `nix build .#vscode-extensions.publisher.name-of-extension`

Instructions on adding extensions at:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/README.md
