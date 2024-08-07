From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alire` tool fails to build on aarch64-darwin
Date: Wed, 07 Aug 2024 15:04:27 +0000
Message-ID: <332550.c2273693753@nixpkgs.nixlore.dev>
In-Reply-To: <332550@nixpkgs.nixlore.dev>
References: <332550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332550#issuecomment-2273693753
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can install Alire from https://alire.ada.dev/, and it can manage your gnat installation for you. If you're having trouble, feel free to ask around in the Matrix room. Unfortunately, I think you'll just have to avoid Nix for this use case for a little while until you or someone else can fix gnat on aarch64-darwin.
