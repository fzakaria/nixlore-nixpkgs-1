From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flarum: init at 1.8.1, module
Date: Mon, 20 May 2024 03:14:34 +0000
Message-ID: <311608.c2119587053@nixpkgs.nixlore.dev>
In-Reply-To: <311608@nixpkgs.nixlore.dev>
References: <311608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311608#issuecomment-2119587053
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > did you used their repo as source for the code? Context: [ngi-nix/ngipkgs#56](https://github.com/ngi-nix/ngipkgs/pull/56)
> 
> Yes, only changes I made were updating the version and hash, some cleanup, and [modifying this line](https://github.com/NixOS/nixpkgs/pull/311608/commits/3d7849c2a927c0e36116f6c47a447b3c700e98b0#diff-d694d99e5b93515b9aeb968b1335e30f9349a205780f0f558d131988c7913decR44) to avoid this error:
> 
> ```
> Cacheable portion of option doc build failed.
> Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
> ```
> 
> I'm open to suggestions especially from someone at ngi-nix, and very willing to add them as maintainer. Just give me a ping.

Thanks for doing this @fsagbuya! I was able to build this successfully. Feel free to add me as second maintainer if you want.
