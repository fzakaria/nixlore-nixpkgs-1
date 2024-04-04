From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: Expose the unpatched kernel
Date: Thu, 04 Apr 2024 16:52:26 +0000
Message-ID: <299736.c2037713201@nixpkgs.nixlore.dev>
In-Reply-To: <299736@nixpkgs.nixlore.dev>
References: <299736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299736#issuecomment-2037713201
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So really the proper thing to do, would be to ditch apply entirely and distinguish between the kernelPackages that the user chooses as a base and the final patched result. But that will require quite some effort (I count 112 files with references to `boot.kernelPackages`)
