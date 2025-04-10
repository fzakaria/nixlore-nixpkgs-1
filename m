From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: build from source
Date: Thu, 10 Apr 2025 21:58:40 +0000
Message-ID: <397639.c2795254327@nixpkgs.nixlore.dev>
In-Reply-To: <397639@nixpkgs.nixlore.dev>
References: <397639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397639#issuecomment-2795254327
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be some platform dependent download? What if you specify `env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";`, like in [this package](https://github.com/NixOS/nixpkgs/blob/c9b36132592661e78fb783d347bf3c769073f014/pkgs/by-name/ch/cherry-studio/package.nix#L56). 

It seems to be common for [electron packages that use yarn](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+electron+yarn+darwin&type=code).
