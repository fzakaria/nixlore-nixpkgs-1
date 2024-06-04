From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Tue, 04 Jun 2024 10:17:29 +0000
Message-ID: <270372.c2147160550@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2147160550
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Nix have naming scheme requirements? If not, is it possible to use `nexusmods-app` for the package name? I'm currently updating our docs and that will be the suggested package name for package maintainers.

Nixpkgs is flexible about names. I've renamed it. Thank you!

> Since you're building from source, you should also set `INSTALLATION_METHOD_PACKAGE_MANAGER`. We have an integrated updater that will notify the user about a new version. If you set this compile constant, we will tell the user to update using their package manager.

[I can't find it in the code](https://github.com/search?q=repo%3ANexus-Mods%2FNexusMods.App%20INSTALLATION_METHOD_PACKAGE_MANAGER&type=code). Did you mean one of [these](https://github.com/search?q=repo%3ANexus-Mods%2FNexusMods.App%20INSTALLATION_METHOD_&type=code), or is it a coming feature? If it's the latter I'd rather put it on the to do list for later versions.
