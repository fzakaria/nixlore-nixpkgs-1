From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode-extensions.sdras.night-owl
Date: Mon, 17 Jun 2024 00:27:47 +0000
Message-ID: <320240.c2171963471@nixpkgs.nixlore.dev>
In-Reply-To: <320240@nixpkgs.nixlore.dev>
References: <320240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320240#issuecomment-2171963471
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look in:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/

Read the README.md:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/README.md

Edit:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/default.nix

Build as:

> nix build .#vscode-extensions.publisher-name.extension-name
