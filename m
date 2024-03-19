From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc-locales
Date: Tue, 19 Mar 2024 10:32:25 +0000
Message-ID: <295433.c2006746800@nixpkgs.nixlore.dev>
In-Reply-To: <295433@nixpkgs.nixlore.dev>
References: <295433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295433#issuecomment-2006746800
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leomeinel : `/build` comes from [here](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox-build-dir). It's a path that only exists within the build sandbox and is used as the working directory.
