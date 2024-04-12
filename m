From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vscode-extensions: add documentation and move extensions with parameters to a directory
Date: Fri, 12 Apr 2024 08:16:51 +0000
Message-ID: <303365.rc1562198288@nixpkgs.nixlore.dev>
In-Reply-To: <303365.rc1562038261@nixpkgs.nixlore.dev>
References: <303365@nixpkgs.nixlore.dev> <303365.rc1562038261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303365#discussion_r1562198288
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix

I considered adding the comment to the main file. But I couldn't make it much shorter (or nice). And then, I realized that I was duplicating information and ideally it should be a single source of truth. So instead, I have replaced the instructions on how to add extension with a reference for the documentation on adding the extension. So that, whenever the person considers adding an extension, the hint for instructions is there. It avoids mixing code and documentation in a badly manner. Let me know if you think it's good enough. Or if you want changes.
