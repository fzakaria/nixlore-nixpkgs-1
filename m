From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix broken tarball URLs
Date: Fri, 29 Nov 2024 17:28:28 +0000
Message-ID: <360157.c2508188078@nixpkgs.nixlore.dev>
In-Reply-To: <360157@nixpkgs.nixlore.dev>
References: <360157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360157#issuecomment-2508188078
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A samba.src --check` replicates the error. Whew.
