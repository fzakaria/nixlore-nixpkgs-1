From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vscode-extensions: add documentation and move extensions with parameters to a directory
Date: Fri, 12 Apr 2024 05:40:44 +0000
Message-ID: <303365.rc1562038261@nixpkgs.nixlore.dev>
In-Reply-To: <303365.patch.354e22ca6bc0@nixpkgs.nixlore.dev>
References: <303365@nixpkgs.nixlore.dev> <303365.patch.354e22ca6bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303365#discussion_r1562038261
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix

I would add a comment at the top of this file referring to the documentation and summarizing the criteria. I think it's likely that people won't become aware of the convention, otherwise. Repeating the most important information here is nice because it reduces the effort required to find the criteria, making it less likely that people will inadvertently miss reading about them if they skip reading the documentation.
