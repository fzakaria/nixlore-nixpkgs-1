From: "darbster145" <darbster145@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sun, 10 Nov 2024 07:28:59 +0000
Message-ID: <347222.c2466621807@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2466621807
X-GitHub-Login: darbster145
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@youwen5  How did you get it built on asahi? I am trying but I am getting the build error others have gotten with not being able to find zen-components.

```
error: builder for '/nix/store/7r8h6yc1n19xih6w6m50kprwjni5gqj1-source.drv' failed with exit code 1;
       last 25 log lines:
       > Submodule 'l10n' (https://github.com/zen-browser/l10n-packs) registered for path 'l10n'
       > Submodule 'src/browser/base/content/zen-components' (https://github.com/zen-browser/components) registered for path 'src/browser/base/content/zen-components'
       > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/l10n'...
       > remote: Enumerating objects: 406, done.
       > remote: Counting objects: 100% (406/406), done.
       > remote: Compressing objects: 100% (204/204), done.
       > remote: Total 406 (delta 163), reused 306 (delta 104), pack-reused 0 (from 0)
       > Receiving objects: 100% (406/406), 192.91 KiB | 936.00 KiB/s, done.
       > Resolving deltas: 100% (163/163), done.
       > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components' failed
       > Failed to clone 'src/browser/base/content/zen-components'. Retry scheduled
       > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components' failed
       > Failed to clone 'src/browser/base/content/zen-components' a second time, aborting
       > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components' failed
       > Failed to clone 'src/browser/base/content/zen-components'. Retry scheduled
       > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components' failed
       > Failed to clone 'src/browser/base/content/zen-components' a second time, aborting
       For full logs, run 'nix log /nix/store/7r8h6yc1n19xih6w6m50kprwjni5gqj1-source.drv'.
error: 1 dependencies of derivation '/nix/store/6n63kq7qpbh6zbh72j3fz28g935088h2-zen-browser-unwrapped-1.0.1-a.12.drv' failed to build
```
