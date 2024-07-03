From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.cupy
Date: Wed, 03 Jul 2024 20:09:38 +0000
Message-ID: <324351.c2207151701@nixpkgs.nixlore.dev>
In-Reply-To: <324351@nixpkgs.nixlore.dev>
References: <324351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324351#issuecomment-2207151701
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge updating to cutensor 2.0.2 fixed the build in combination with my cupy patch. Is there an established process for editing the manifest files: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/cuda-modules/cutensor/manifests/
to add the hashes/sizes for all archs? I hacked in linux-x86_64 by hand to get it to work.
