From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nglview: init at 3.1.4
Date: Wed, 12 Mar 2025 08:45:30 +0000
Message-ID: <370257.c2717078577@nixpkgs.nixlore.dev>
In-Reply-To: <370257@nixpkgs.nixlore.dev>
References: <370257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370257#issuecomment-2717078577
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know, that even your own system doesn't work properly? I've got the following:
```sh
error: flake 'git+file:///home/ulysses/projects/nixpkgs' does not provide attribute 'packages.x86_64-linux.default' or 'defaultPackage.x86_64-linux'
```
by running `nix shell` as mentioned in the workflow error message. What is the official way to build your repository?
