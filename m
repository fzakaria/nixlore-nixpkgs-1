From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.4.0 -> 5.5.1
Date: Thu, 27 Jun 2024 20:21:36 +0000
Message-ID: <322907.c2195605478@nixpkgs.nixlore.dev>
In-Reply-To: <322907@nixpkgs.nixlore.dev>
References: <322907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322907#issuecomment-2195605478
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, @Lassulus. When building `yubikey-manager` from this branch (`nix build .#yubikey-manager`) on `aarch64-darwin` no file named `ykman-gui` is found in the `result/` directory-tree.

Can you provide further info and context for the issue you posted?
* What command is used to run `ykman-gui`?
* Which command was used to install `ykman-gui`?
* On which system (version and arch) is `ykman-gui` run?
