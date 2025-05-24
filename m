From: "ptrca" <ptrca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free: the archive link is 404
Date: Sat, 24 May 2025 15:58:53 +0000
Message-ID: <410560.c2906904245@nixpkgs.nixlore.dev>
In-Reply-To: <410560@nixpkgs.nixlore.dev>
References: <410560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410560#issuecomment-2906904245
X-GitHub-Login: ptrca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already got a free license from hexrays. And I downloaded the `ida-free.run` manually. However setting ida depenencies is hard enough for me.

**Edit**: I changed the `package.nix` file to use my local path instead, and used `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'` to build it. Now ida runs successfully.

If the maintainer are worrying about legal issue of the archive link, you could change the issue title, or close this issue and continue discussion elsewhere.
