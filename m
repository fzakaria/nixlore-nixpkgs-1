From: "B1kku" <B1kku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Mon, 22 Jan 2024 23:09:50 +0000
Message-ID: <279285.c1904991565@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1904991565
X-GitHub-Login: B1kku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If arguments should be supplied through `--jvm-arg` could an option to also add them through the package be added?

In my current case I use jdtls with neovim and adding lombok through the neovim config was less than ideal for me, whereas adding it through the package I have lombok be tied to jdtls and managed by Nix.
