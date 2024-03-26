From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 23:35:09 +0000
Message-ID: <299294.c2021647230@nixpkgs.nixlore.dev>
In-Reply-To: <299294@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#issuecomment-2021647230
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what you mean here? Do you want me to move over to `pkgs/by-name` OR stay in `os-specific/darwin` and remove the entry from `all-packages.nix`?

Sorry about my wording. Please keep `pkgs/os-specific/darwin/itsycal/default.nix` as is and leave the `itsycal` entry in `pkgs/top-level/all-packages.nix`.

The only thing we need now is to add your maintainer metadata to `maintainers/maintainer-list.nix`
