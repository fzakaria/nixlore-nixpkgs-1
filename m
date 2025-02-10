From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3{9,10}: build python3{9,10}-doc error
Date: Mon, 10 Feb 2025 04:30:34 +0000
Message-ID: <380291.c2646894544@nixpkgs.nixlore.dev>
In-Reply-To: <380291@nixpkgs.nixlore.dev>
References: <380291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380291#issuecomment-2646894544
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
✓  /e/nixos  
 nix build .#python310.doc
path '/etc/nixos' does not contain a 'flake.nix', searching up
error: could not find a flake.nix file

1  /e/nixos  
 nix build .#python311.doc
path '/etc/nixos' does not contain a 'flake.nix', searching up
error: could not find a flake.nix file

1  /e/nixos  
 nix build .#python39.doc
path '/etc/nixos' does not contain a 'flake.nix', searching up
error: could not find a flake.nix file

1  /e/nixos  
```
