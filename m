From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Borgbackup missing FUSE dependency on Darwin
Date: Fri, 13 Sep 2024 13:58:44 +0000
Message-ID: <339659.c2349032691@nixpkgs.nixlore.dev>
In-Reply-To: <339659@nixpkgs.nixlore.dev>
References: <339659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339659#issuecomment-2349032691
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS does not ship a FUSE driver. You must install one yourself.

Last time I used a mac the only driver available was osxfuse which is a proprietary kernel extension, so I noped out of that.  
I saw a NFS-based implementation a while ago but I don't know what became of that.

Nix manages userspace components. Kernel components are only touched via NixOS and that's not a thing on macOS.
