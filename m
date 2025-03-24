From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vscode: Disable symbol stripping for VSCode
Date: Mon, 24 Mar 2025 13:17:24 +0000
Message-ID: <392444.c2748105536@nixpkgs.nixlore.dev>
In-Reply-To: <392444@nixpkgs.nixlore.dev>
References: <392444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392444#issuecomment-2748105536
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply setting `dontStrip = false;` does not help, I suspect patchElf in the fixup phase is interfering somehow: https://github.com/microsoft/vscode/issues/239579#issuecomment-2711847192
