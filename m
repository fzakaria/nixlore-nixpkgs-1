From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: improve desktop file handling
Date: Sun, 11 Aug 2024 00:54:38 +0000
Message-ID: <333735.rc1712841016@nixpkgs.nixlore.dev>
In-Reply-To: <333735.rc1712732903@nixpkgs.nixlore.dev>
References: <333735@nixpkgs.nixlore.dev> <333735.rc1712732903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333735#discussion_r1712841016
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix

Okay that seems to also require installing this file (https://github.com/microsoft/vscode/blob/main/resources/linux/code-workspace.xml) to some location and then referring to it somehow. You're welcome to investigate it in a separate PR, I'd rather not add an invalid MIME type here.
