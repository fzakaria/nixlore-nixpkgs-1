From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to choose between gpl3Only and gpl3Plus, deprecate gpl3
Date: Fri, 19 Apr 2024 12:08:15 +0000
Message-ID: <304000.c2066435499@nixpkgs.nixlore.dev>
In-Reply-To: <304000@nixpkgs.nixlore.dev>
References: <304000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304000#issuecomment-2066435499
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the borgo side, could this be addressed by setting `config.blocklistedLicenses` to include all the deprecated ones?

My idea would be adding an extra `check-meta-strict.nix` or adding some flags to `check-meta.nix`. We can block more non-standard styles altogether, for example https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
