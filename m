From: "dbohdan" <dbohdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml has large closure
Date: Sun, 14 Jun 2026 15:12:45 +0000
Message-ID: <387673.c4702149534@nixpkgs.nixlore.dev>
In-Reply-To: <387673@nixpkgs.nixlore.dev>
References: <387673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387673#issuecomment-4702149534
X-GitHub-Login: dbohdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an unfortunate dependency chain. As Remarshal's maintainer, I'd like to note that [v2.1.1](https://github.com/remarshal-project/remarshal/releases/tag/v2.1.1) replaces rich-argparse with a small custom help formatter and drops the Rich dependency. If closure size or other concerns come up in the future, you can reach me by opening an issue in [Remarshal's tracker](https://github.com/remarshal-project/remarshal/issues).
