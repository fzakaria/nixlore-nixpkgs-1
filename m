From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 05:05:52 +0000
Message-ID: <322388.c2190715263@nixpkgs.nixlore.dev>
In-Reply-To: <322388@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#issuecomment-2190715263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it just me?  The final llvm for aarch64 won't pass tests (tried twice):
```
       > Testing Time: 1391.42s
       >   Unsupported      :  2065
       >   Passed           : 41654
       >   Expectedly Failed:   151
       >   Unresolved       :  2685
       >   Failed           :   585
```
