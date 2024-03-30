From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-upstream: init at 1.1.0
Date: Sat, 30 Mar 2024 02:00:37 +0000
Message-ID: <299851.c2027874094@nixpkgs.nixlore.dev>
In-Reply-To: <299851@nixpkgs.nixlore.dev>
References: <299851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299851#issuecomment-2027874094
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's supposed to use the ambient Git version in the `$PATH`, which is not necessarily the default `git` from Nixpkgs.

See other `git-*` tools that also don't include `git` for similar reasons:

- https://github.com/NixOS/nixpkgs/blob/7232f19f7fb710e3554cafaa9d8e93cff8273b59/pkgs/applications/version-management/git-absorb/default.nix
- https://github.com/NixOS/nixpkgs/blob/7232f19f7fb710e3554cafaa9d8e93cff8273b59/pkgs/by-name/gi/git-releaser/package.nix
- https://github.com/NixOS/nixpkgs/blob/7232f19f7fb710e3554cafaa9d8e93cff8273b59/pkgs/by-name/gi/git-get/package.nix
- https://github.com/NixOS/nixpkgs/blob/7232f19f7fb710e3554cafaa9d8e93cff8273b59/pkgs/by-name/gi/git-instafix/package.nix
- https://github.com/NixOS/nixpkgs/blob/7232f19f7fb710e3554cafaa9d8e93cff8273b59/pkgs/by-name/gi/git-together/package.nix
- https://github.com/NixOS/nixpkgs/blob/7232f19f7fb710e3554cafaa9d8e93cff8273b59/pkgs/by-name/gi/git-agecrypt/package.nix

etc. etc. etc.
