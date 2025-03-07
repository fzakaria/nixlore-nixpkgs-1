From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 07 Mar 2025 01:30:00 +0000
Message-ID: <351056.rc1984270546@nixpkgs.nixlore.dev>
In-Reply-To: <351056.rc1978514534@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.rc1978514534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1984270546
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay

Something like

```sh
$> source update-scripts-library.sh
$> ./update-package-set elpa elpa-devel # Local generation
$> test-package-sets elpa elpa-devel
$> commit-packagesets elpa elpa-devel
```
