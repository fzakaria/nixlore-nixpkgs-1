From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `update_installed_extensions.sh` will ALWAYS fail with the redhat.java (and possibly others) extensions
Date: Wed, 26 Mar 2025 02:17:08 +0000
Message-ID: <329271.c2753067077@nixpkgs.nixlore.dev>
In-Reply-To: <329271@nixpkgs.nixlore.dev>
References: <329271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329271#issuecomment-2753067077
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted to bring this up again, and possibly raise some discussion around https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix. Is it possible we could rewrite this FOD to unpack the zip and use those contents for the hash rather than the zip itself, given that zip is already well-known to be non-deterministic, and partially part of why this issue happens?
