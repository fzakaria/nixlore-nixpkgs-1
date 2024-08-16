From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waydroid service cannot be manually stopped completely (automatically starts again)
Date: Fri, 16 Aug 2024 08:14:05 +0000
Message-ID: <334687.c2293045755@nixpkgs.nixlore.dev>
In-Reply-To: <334687@nixpkgs.nixlore.dev>
References: <334687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334687#issuecomment-2293045755
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Waydroid now uses the following systemd service by default: https://github.com/waydroid/waydroid/blob/main/systemd/waydroid-container.service guess ExecStop and ExecStopPost are redundant.

Yeah, [since 1.4.0 waydroid version, `ExecPost` and `ExecStopPost` directives are removed from waydroid-container.service](https://github.com/waydroid/waydroid/commit/d53da44f7292b3c9acd00b316a6fb248a9dd96d8#diff-2d908a3d79f4759882f3f4fb7e5e0cb838008b6702093b298b536992b06b8b93L6-L7). Currently, version 1.4.2 is the latest in nixpkgs.
