From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vimPlugins.avante-nvim_0.0.23_=E2=86=92_lat?= =?utf-8?q?est_revision?=
Date: Fri, 09 May 2025 20:36:53 +0000
Message-ID: <405588.c2867823797@nixpkgs.nixlore.dev>
In-Reply-To: <405588@nixpkgs.nixlore.dev>
References: <405588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405588#issuecomment-2867823797
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add `extraArgs = [ "--version=branch" ];` to the update script to avoid reverting back to the tagged release.
E.g.:
https://github.com/NixOS/nixpkgs/blob/9cc7df71a71b700fd3515bdc7c28dae2b53be860/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix#L48
