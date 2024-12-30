From: "drxm1" <drxm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: g15 Daemon
Date: Mon, 30 Dec 2024 15:33:52 +0000
Message-ID: <368642.c2565631314@nixpkgs.nixlore.dev>
In-Reply-To: <368642@nixpkgs.nixlore.dev>
References: <368642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368642#issuecomment-2565631314
X-GitHub-Login: drxm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[drvlog.txt](https://github.com/user-attachments/files/18275797/drvlog.txt)

I can confirm the build failure which seems to be in libg15render and upload the derivation logs as well. I think it is about the same as DockterTeagle already uploaded, but maybe it is useful for somebody.

OS Name: NixOS 25.05 (Warbler)
Build ID: 25.05.20241201.ac35b10
system: x86_64-linux
Nix shell: 2.24.10
experimental-features: fetch-tree flakes nix-command
extra-platforms: i686-linux x86_64-v1-linux x86_64-v2-linux x86_64-v3-linux x86_64-v4-linux
