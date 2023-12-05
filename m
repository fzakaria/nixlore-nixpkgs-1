From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simple-scan: FileChooser dialog causes crash when saving
Date: Tue, 05 Dec 2023 14:45:14 +0000
Message-ID: <271991.c1840935155@nixpkgs.nixlore.dev>
In-Reply-To: <271991@nixpkgs.nixlore.dev>
References: <271991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271991#issuecomment-1840935155
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also set the variable manually `NIX_DEBUG_INFO_DIRS=$(nix-build -A gtk4.debug)/lib/debug`.

But note that you will want to use `gdb` from Nixpkgs for that variable to work so also run `PATH="$(nix-build -A gdb)/bin:$PATH" coredumpctl gdb`
