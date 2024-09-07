From: "jee-mj" <jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lmstudio-cuda / lmstudio-rocm
Date: Sat, 07 Sep 2024 20:39:46 +0000
Message-ID: <340346.c2336433660@nixpkgs.nixlore.dev>
In-Reply-To: <340346@nixpkgs.nixlore.dev>
References: <340346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340346#issuecomment-2336433660
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your report!
> 
> @cig0 , @crertel , unfortunately, I'm aarch64-darwin and headless x86_64-linux, only. Are you guys maybe running an x86_64-linux with GPU and can verify, test, maybe even fix our package?
> 
> @jee-mj , if you had any further pointer for us, maybe that's helpful, too.
> 
> Anyway: I unfortunately cannot really do a lot about it at this point in time due to lack of a suitable computer to reproduce and debug the issue.

Hi @eeedean, thank you for the quick response. Yes, I can test this for you. You can refer to GPT4ALL in nixpkgs for reference and you can also have a look at [this link to nixos search](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=cudaPackages) for the relevant packages since I will not be assisting by writing any code for this black-box product.

_edit: I have access to a 7600X and GTX 3090 which can be verified [here](https://github.com/jee-mj/dotFiles/blob/1676a39032e25f1ac184035e6537e05706424cee/flake/system/ws.nix#L24)._
