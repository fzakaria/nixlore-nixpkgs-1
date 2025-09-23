From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `update_installed_extensions.sh` will ALWAYS fail with the redhat.java (and possibly others) extensions
Date: Tue, 23 Sep 2025 05:43:26 +0000
Message-ID: <329271.c3322512364@nixpkgs.nixlore.dev>
In-Reply-To: <329271@nixpkgs.nixlore.dev>
References: <329271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329271#issuecomment-3322512364
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe should specify the system in src. Using the extensions from nixpkgs ; nix-vscode-extensions might be a better idea. This script is probably better off being deleted.
