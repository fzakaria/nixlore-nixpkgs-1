From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Sun, 26 Jan 2025 14:40:11 +0000
Message-ID: <367406.c2614452142@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#issuecomment-2614452142
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pbrt

This one is peculiar, because they use their own version of openexr (a fork) that they have vendored through a submodule... which is of course vastly outdated, and probably very vulnerable too. I plan on opening an upstream issue, but should we mark pbrt as insecure?
