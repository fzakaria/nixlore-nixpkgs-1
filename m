From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cuda_sanitizer_api: outputs split improperly
Date: Fri, 18 Oct 2024 10:42:11 +0000
Message-ID: <349426.c2422169747@nixpkgs.nixlore.dev>
In-Reply-To: <349426@nixpkgs.nixlore.dev>
References: <349426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349426#issuecomment-2422169747
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can start fixing this by overriding `outputs = [ "out" ]` for `cuda_sanitizer_api` in `pkgs/development/cuda-modules/cuda/overrides.nix` (there are examples there) and are encouraged to open a PR. As for really splitting the outputs, we need to research how cuda_sanitizer_api is actually used as a library if at all

Thanks
