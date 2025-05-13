From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: greatly reduce the chance of the bootloader script rendering the system unbootable
Date: Tue, 13 May 2025 09:49:36 +0000
Message-ID: <406537.c2875798252@nixpkgs.nixlore.dev>
In-Reply-To: <406537@nixpkgs.nixlore.dev>
References: <406537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406537#issuecomment-2875798252
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my two cents on this, why not list the files to remove, copy over the new files, then remove the old ones?

This way even if the system is shut down in the middle of this your system won't be bricked
