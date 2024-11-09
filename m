From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neoconf-nvim: add dependencies
Date: Sat, 09 Nov 2024 13:32:07 +0000
Message-ID: <354673.c2466216049@nixpkgs.nixlore.dev>
In-Reply-To: <354673@nixpkgs.nixlore.dev>
References: <354673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354673#issuecomment-2466216049
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Do you have a specific local build system that allows you to run the build on all platforms? Any suggestions on how to configure this?

Can set do it with multiple computers and setting up remote builders. X86_64 Linux can also build arm with binfmt and qemu. Aarch64 Darwin can build x86 Darwin with Rosetta
