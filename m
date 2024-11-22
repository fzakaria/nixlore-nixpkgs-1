From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] deno.fetchDeps: init
Date: Fri, 22 Nov 2024 21:23:20 +0000
Message-ID: <358252.c2494841634@nixpkgs.nixlore.dev>
In-Reply-To: <358252@nixpkgs.nixlore.dev>
References: <358252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358252#issuecomment-2494841634
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will break the FODs almost instantly if Deno changes anything in how they pull deps, and also is probably not reproducible between platforms when platform-specific dependencies are used.
> 
> Does Deno have a flag that can mitigate at least the second issue?

I at least have tested this on aarch64-linux and x86_64-linux, and it seems to work just fine. As for the former issue, I believe we could do what pnpm did and just pin Deno versions
