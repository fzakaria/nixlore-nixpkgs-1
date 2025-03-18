From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.rooveterinaryinc.roo-cline: init at 3.8.6
Date: Tue, 18 Mar 2025 18:58:33 +0000
Message-ID: <391039.rc2001792703@nixpkgs.nixlore.dev>
In-Reply-To: <391039.rc2001730482@nixpkgs.nixlore.dev>
References: <391039@nixpkgs.nixlore.dev> <391039.rc2001730482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391039#discussion_r2001792703
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix b/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix

TBH, just like the gnome update script, I wish there was an update script that could update all of these extensions in one go.

They are mostly in one file, and all we need to do is fetch a file and hash it.
