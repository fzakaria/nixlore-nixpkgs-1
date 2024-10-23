From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 07:34:08 +0000
Message-ID: <350654.c2431152189@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2431152189
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we are going to add python package then other packages depending on it should be updated, eg:

- https://github.com/NixOS/nixpkgs/blob/4e031c3c925cd463351a0fb9ee72f04a0e1c6964/pkgs/by-name/ru/ruff-lsp/package.nix#L30
- https://github.com/NixOS/nixpkgs/blob/4e031c3c925cd463351a0fb9ee72f04a0e1c6964/pkgs/by-name/op/openapi-python-client/package.nix#L53
