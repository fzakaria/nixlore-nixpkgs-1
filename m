From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Tue, 05 Mar 2024 13:26:46 +0000
Message-ID: <293498.rc1512823623@nixpkgs.nixlore.dev>
In-Reply-To: <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1512823623
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh

Does this implementation allow for enough flexibility for uncommon use-cases (see karabiner-elements) while still making "good" assumptions about the general layout/content of DMGs and PKGs, e.g. unpack any `Payload*` using `bsdtar` contained in a `.pkg` file?
