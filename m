From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Sun, 27 Oct 2024 14:34:19 +0000
Message-ID: <318772.c2440048318@nixpkgs.nixlore.dev>
In-Reply-To: <318772@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#issuecomment-2440048318
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash mismatch:

```
$ nix build --file /nix/store/c1gil5ixb49vw9a2pr8scxjjzgmifnnx-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/keenan/.cache/nixpkgs-review/pr-318772-3/nixpkgs nixpkgs-overlays=/tmp/tmppvoiobvh' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/keenan/.cache/nixpkgs-review/pr-318772-3/nixpkgs --argstr nixpkgs-config-path /tmp/tmpvw85l2bq.nix --argstr attrs-path /home/keenan/.cache/nixpkgs-review/pr-318772-3/attrs.nix
error: hash mismatch in fixed-output derivation '/nix/store/00g2w8kw7k8dwlxary783xs20h8cpwzw-source.drv':
         specified: sha256-dNIDKVqY0DJ4mzH/6KDUcdqsQHOIYTbvtpQlzRsd2LY=
            got:    sha256-tFqze3xN1XECY74Gj0nScis7DVNOZO4wcfeA7mNZT5M=
error: 1 dependencies of derivation '/nix/store/aks3km43hgfqmhlcrz2llxkfqax5hiyq-klassy-6.2.breeze6.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n2a0m073xh8saagj3y19if8am5iz8lpg-klassy-6.2.breeze6.2.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/0ypfaw40cakq760d9ic4draqj1mrwga0-review-shell.drv' failed to build
```
