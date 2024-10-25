From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff-lsp: ruff is now a python package
Date: Fri, 25 Oct 2024 16:28:10 +0000
Message-ID: <350729.rc1817008684@nixpkgs.nixlore.dev>
In-Reply-To: <350729.rc1813079422@nixpkgs.nixlore.dev>
References: <350729@nixpkgs.nixlore.dev> <350729.rc1813079422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350729#discussion_r1817008684
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff-lsp/package.nix b/pkgs/by-name/ru/ruff-lsp/package.nix

This is still required. Ruff is looked up from the PATH and it has to be present.
Because tests don't run through the wrapper yet, we have to provide it in the checkInputs.
