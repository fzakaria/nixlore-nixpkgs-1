From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbsigntool aarch64 cross
Date: Sat, 06 Apr 2024 01:15:26 +0000
Message-ID: <300071.c2040841576@nixpkgs.nixlore.dev>
In-Reply-To: <300071@nixpkgs.nixlore.dev>
References: <300071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300071#issuecomment-2040841576
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, i just learned about the `binfmt` nixos module. Cross build is still broken for `aarch64-linux` with `boot.binfmt.emulatedSystems = [ "aarch64-linux"]` though (although it does break later in the build process), so keeping this open.
