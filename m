From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Mon, 18 Dec 2023 07:51:07 +0000
Message-ID: <262152.c1859713793@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1859713793
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this doesn't have the `bashWithDefaultShellUtils` as a shell instead of `${bash}/bin/bash` that was recently added to bazel_6:

https://github.com/NixOS/nixpkgs/blob/459e800b0475d6804808798f67a5f58e3294a6e4/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix#L452-L454

Does this introduce a regression for #265040? If so: Is this intended?
