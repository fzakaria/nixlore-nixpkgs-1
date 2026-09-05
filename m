From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `system.etc.overlay` doesn't create /etc/NIXOS file
Date: Sat, 05 Sep 2026 17:03:07 +0000
Message-ID: <341453.c5553383978@nixpkgs.nixlore.dev>
In-Reply-To: <341453@nixpkgs.nixlore.dev>
References: <341453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341453#issuecomment-5553383978
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, VS Code [checks](https://github.com/microsoft/vscode/blob/d9637b3f2faa8f8ce0636e556291fdb1ba714c0b/cli/src/util/prereqs.rs#L175) whether `/etc/NIXOS` exists to avoid mandating glibc versions. I encountered this issue while trying to use VS Code Remote-SSH after enabling `system.etc.overlay`.

Should we set `/etc/NIXOS` by default?
