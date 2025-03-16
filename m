From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Sun, 16 Mar 2025 01:27:59 +0000
Message-ID: <367406.rc1997455386@nixpkgs.nixlore.dev>
In-Reply-To: <367406.patch.2ddb856be5f6@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev> <367406.patch.2ddb856be5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#discussion_r1997455386
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix

Would be nice to split the two renamings into separate commits so that git can track the renames (for blame). That is:

- `default.nix` → `2.nix`
- `3.nix` → `default.nix`

Or maybe just keep the `3.nix` name so that we do not need to do the shuffle again once `4` is released.
