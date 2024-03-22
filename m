From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: use `makeBinaryWrapper`
Date: Fri, 22 Mar 2024 10:33:52 +0000
Message-ID: <297790.c2014800199@nixpkgs.nixlore.dev>
In-Reply-To: <297790@nixpkgs.nixlore.dev>
References: <297790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297790#issuecomment-2014800199
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/0f150faf98c9e5d9709bfb63fc9c23f45399baef/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh#L37
> 
> I believe makeWrapper and makeBinaryWrapper are the same

It depends on which hook was added to `nativeBuildInputs`, and you can see by the filename (`make-binary-wrapper.sh`) that you linked the `makeBinaryWrapper` implementation of the bash function `makeWrapper`, while what you had written originally in the PR was using the `makeWrapper` impl of the bash function `makeWrapper`, which is different:

https://github.com/NixOS/nixpkgs/blob/d44b87d86f64b756e65cbf89506ca738a7204788/pkgs/build-support/setup-hooks/make-wrapper.sh#L36
