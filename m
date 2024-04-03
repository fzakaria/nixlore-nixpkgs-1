From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm: add updateScript
Date: Wed, 03 Apr 2024 19:45:47 +0000
Message-ID: <298803.c2035444544@nixpkgs.nixlore.dev>
In-Reply-To: <298803@nixpkgs.nixlore.dev>
References: <298803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298803#issuecomment-2035444544
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still can't update when I run `nix-update dwm`
```
Traceback (most recent call last):
  File "/nix/store/62anyhxs5ca3vyqlpd9hyx1bi98wwx7m-nix-update-1.3.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/62anyhxs5ca3vyqlpd9hyx1bi98wwx7m-nix-update-1.3.0/lib/python3.11/site-packages/nix_update/__init__.py", line 291, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/62anyhxs5ca3vyqlpd9hyx1bi98wwx7m-nix-update-1.3.0/lib/python3.11/site-packages/nix_update/update.py", line 361, in update
    update_hash = update_version(
                  ^^^^^^^^^^^^^^^
  File "/nix/store/62anyhxs5ca3vyqlpd9hyx1bi98wwx7m-nix-update-1.3.0/lib/python3.11/site-packages/nix_update/update.py", line 299, in update_version
    new_version = fetch_latest_version(
                  ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/62anyhxs5ca3vyqlpd9hyx1bi98wwx7m-nix-update-1.3.0/lib/python3.11/site-packages/nix_update/version/__init__.py", line 135, in fetch_latest_version
    raise VersionError(
nix_update.errors.VersionError: Please specify the version. We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/notabug/pypi/savannah/sourcehut/rubygems projects right now

```
