From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lgogdownloader: disable GUI by default and enable build on darwin
Date: Tue, 29 Jul 2025 19:55:43 +0000
Message-ID: <396299.c3133852992@nixpkgs.nixlore.dev>
In-Reply-To: <396299@nixpkgs.nixlore.dev>
References: <396299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396299#issuecomment-3133852992
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go for default `enableGui ? false` and maybe provide a `lgogdownloader-gui`.

Also builds on `x86_64-darwin` without gui.
