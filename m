From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Nixpkgs meta] Add linting for common anti-patterns in CI
Date: Tue, 10 Jun 2025 23:53:18 +0000
Message-ID: <410468.c2960832487@nixpkgs.nixlore.dev>
In-Reply-To: <410468@nixpkgs.nixlore.dev>
References: <410468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410468#issuecomment-2960832487
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Side note, does the OfBorg GitHub Action give a note of warnings during builds, which would be missed otherwise? For example, `substituteStream --replace`.

Ofborg does not track warnings AFAIK. They are however useful target for `grep` if you for example have a dump of all build logs from hydra.
