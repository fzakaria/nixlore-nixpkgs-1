From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 15:19:22 +0000
Message-ID: <350654.c2432598068@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2432598068
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we are going to add python package then other packages depending on it should be updated, eg:

ruff-lsp:
 -  https://github.com/NixOS/nixpkgs/pull/350729

`openapi-python-client` is in two parts:
  - #350731 raises the upper bound for ruff
  - #350733 uses ruff as a python library
