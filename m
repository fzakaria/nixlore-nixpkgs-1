From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 4.8.1 -> 4.9.4, build from source, rename package
Date: Tue, 09 Jan 2024 18:14:32 +0000
Message-ID: <279795.c1883553565@nixpkgs.nixlore.dev>
In-Reply-To: <279795@nixpkgs.nixlore.dev>
References: <279795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279795#issuecomment-1883553565
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ckiee previously there was a line which added `cc` to the library path, which I removed:
> 
> ```
> --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ]}"
> ```
> 
> Why was this needed originally? Was it just something needed for pre-packaged electron apps?

yes, i think they just shipped some weird binary, i'm not too sure - probably a libstdc++ thing
