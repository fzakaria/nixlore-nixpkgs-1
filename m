From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Thu, 20 Jun 2024 17:04:55 +0000
Message-ID: <320432.c2181157325@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2181157325
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek Yes, this seems to still occur on aarch64-linux as well. Not entirely sure why we are still facing this issue. Looking at the documentation comments in `config.example.toml` in rust, it should work. Likely an upstream issue with rustc not detecting things right?
