From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli-extensions.rdbms-connect: init at 1.0.6
Date: Sun, 16 Jun 2024 17:47:49 +0000
Message-ID: <317841.c2171785969@nixpkgs.nixlore.dev>
In-Reply-To: <317841@nixpkgs.nixlore.dev>
References: <317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317841#issuecomment-2171785969
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the commit messages: Could you put the `maintainers: add obreitwi` commit first? So you don't need a separate commit and can squash `chore: add obreitwi as maintainer` into `azure-extensions.rdbms-connect: init at 1.0.6`.
`fix: propagate build inputs of extensions` should be be `azure-cli: propagate build inputs of extensions`.
