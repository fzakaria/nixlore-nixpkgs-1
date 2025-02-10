From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 10 Feb 2025 22:15:06 +0000
Message-ID: <375328.rc1949974939@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1923297467@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1923297467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1949974939
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,68 +1,68 @@
>  /*
>    List of NixOS maintainers.
> -   ```nix

Running `nixfmt` on the file from master, both before & after adding the attribute with your data, doesn't result in such a large diff for me.

Try rebasing on master, dropping these changes to this, re-adding your attribute, and committing it as a separate commit that precedes the package init: https://github.com/NixOS/nixpkgs/blob/773e1bd8f733a4ea63a247754e24cb5844cc3f30/CONTRIBUTING.md#commit-conventions

> When adding yourself as maintainer in the same pull request, make a separate commit with the message `maintainers: add <handle>`. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/773e1bd8f733a4ea63a247754e24cb5844cc3f30/maintainers/README.md) for details.
