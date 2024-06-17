From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli-extensions.rdbms-connect: init at 1.0.6
Date: Mon, 17 Jun 2024 06:24:09 +0000
Message-ID: <317841.c2172382315@nixpkgs.nixlore.dev>
In-Reply-To: <317841@nixpkgs.nixlore.dev>
References: <317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317841#issuecomment-2172382315
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obreitwi Sorry, had to make some more adjustments.

- I've added a commit allowing to set `meta.maintainers` on the extensions. When asking you to add yourself as maintainer, I meant to the extension, not the whole azure-cli package, assuming that was possible, but it wasn't.
- I've moved your entry as maintainer over to the extension (now that this is possible).
- Fixed the formatting, using nixpkgs-fmt for now.
- I've scoped the `with python3Packages;` to a list of only the Python packages, and moved the other external dependency into a separate list. This is just for precaution and style, variables escaping a scope are discouraged (someone could add a mycli package to python packages and the meaning would change).

Thanks for the contribution and sorry for the back and forth. This is the first time someone adds an extension.
