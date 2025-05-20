From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reverse_ssh
Date: Tue, 20 May 2025 13:27:58 +0000
Message-ID: <384404.c2894414331@nixpkgs.nixlore.dev>
In-Reply-To: <384404@nixpkgs.nixlore.dev>
References: <384404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384404#issuecomment-2894414331
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the package locally should be safe as long as there is no malicious software running on the server since `/nix/store` is available to all users and I assume the private key is baked into the server binary.
