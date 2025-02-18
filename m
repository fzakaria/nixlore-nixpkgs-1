From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mayavi: fix build, pin to numpy_1
Date: Tue, 18 Feb 2025 07:07:10 +0000
Message-ID: <382970.c2664781646@nixpkgs.nixlore.dev>
In-Reply-To: <382970@nixpkgs.nixlore.dev>
References: <382970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382970#issuecomment-2664781646
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> badPlatforms = [
>   # Fails during stripping with:
>   # The file was not recognized as a valid object file
>   lib.systems.inspect.patterns.isDarwin
> ];
> ```

i thought  `badPlatforms` is for hydra only ?
