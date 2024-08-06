From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli-extensions: Expose `mkAzExtension`
Date: Tue, 06 Aug 2024 12:23:14 +0000
Message-ID: <326519.c2271162767@nixpkgs.nixlore.dev>
In-Reply-To: <326519@nixpkgs.nixlore.dev>
References: <326519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326519#issuecomment-2271162767
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what peoples expectations are regarding the stability of exposed builders, but otherwise I don't see a problem exposing this through `azure-cli.passthru`. I can do some testing and open a PR.

_Also, feel free to ping maintainers of a package for such issues, I didn't notice this issue for a month._
