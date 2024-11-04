From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `recutils`: Encryption support, UUID support, Bash builtins
Date: Mon, 04 Nov 2024 02:27:32 +0000
Message-ID: <351773.c2453721360@nixpkgs.nixlore.dev>
In-Reply-To: <351773@nixpkgs.nixlore.dev>
References: <351773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351773#issuecomment-2453721360
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the x86_86-darwin test failed: I can try and debug the compilation if this is something worth doing

       > rec-sex-parser.c:70:5: error: call to undeclared function 'sexlex_destroy'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >     sexlex_destroy (parser->scanner);
       >     ^
       > 3 errors generated.
       > make[2]: *** [Makefile:2052: rec-sex-parser.lo] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-recutils-1.9.drv-0/recutils-1.9/src'
       > make[1]: *** [Makefile:1904: all] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-recutils-1.9.drv-0/recutils-1.9/src'
       > make: *** [Makefile:1889: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/1k6qhq9rhm6rjlfragcq6ayha5ap7v99-recutils-1.9.drv'.
