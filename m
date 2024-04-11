From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Thu, 11 Apr 2024 22:11:57 +0000
Message-ID: <288162.c2050643654@nixpkgs.nixlore.dev>
In-Reply-To: <288162@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#issuecomment-2050643654
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Commit messages need improvement:
  - NixOS module commit should be: `nixos/kubeswitch: init`
  - `kubeswitch` package commit should be: `kubeswitch: fix package` (You can expand the `subtitle` or add more information to the body of commit message. I'm trying to convey the format. Not the content.)
  - Both titles of commit messages should be in `lowercase`.

* Consider using [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nixfmt) for formatting of files. You might find it useful.
