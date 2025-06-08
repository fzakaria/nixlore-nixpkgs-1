From: "Hasnep" <Hasnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.detachhead.basedpyright: init at 1.29.2
Date: Sun, 08 Jun 2025 05:07:09 +0000
Message-ID: <413088.c2953558898@nixpkgs.nixlore.dev>
In-Reply-To: <413088@nixpkgs.nixlore.dev>
References: <413088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413088#issuecomment-2953558898
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I'm happy to move it, just interested if this is the strategy for all new VSCode extension packages?

At the top of `pkgs/applications/editors/vscode/extensions/default.nix` it says:

> Before adding a new extension, read ./README.md

And in the README.md it says:

> * Move extension to a discrete directory whenever the extension needs extra parameters/packages (at top of the file) or other files (such as patches, update script, components). Global index file parameters/packages should be utilities shared by many extensions. Extension specific parameters/packages should not be in the global index page.

That sounded like I should put the extension in the `default.nix` unless it had a reason not to. If putting all new packages in their own directory is the plan going forward, I can update the README to reflect that :)
