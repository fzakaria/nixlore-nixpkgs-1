From: "xave" <xave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alire` tool fails to build on aarch64-darwin
Date: Tue, 06 Aug 2024 23:41:01 +0000
Message-ID: <332550.c2272345289@nixpkgs.nixlore.dev>
In-Reply-To: <332550@nixpkgs.nixlore.dev>
References: <332550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332550#issuecomment-2272345289
X-GitHub-Login: xave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that the `gnat` toolchain does not work. So I cannot even install `gnat` via nix. Means I am going cowboy for the whole thing on the wild wild web.
