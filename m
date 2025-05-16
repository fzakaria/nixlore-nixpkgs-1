From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: may 2025 releases
Date: Fri, 16 May 2025 13:12:44 +0000
Message-ID: <407447.c2886689533@nixpkgs.nixlore.dev>
In-Reply-To: <407447@nixpkgs.nixlore.dev>
References: <407447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407447#issuecomment-2886689533
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/wmm6q4mmqycwmfqmfs9zwpr7flb8zc0p-dotnet-runtime-9.0.5-osx-arm64.tar.gz.drv':
         specified: sha512-gJ2LNvTRMzsOAMzSma0l0cr05mn7QdgU/OTv0SNHsQR+GMzGyjBC/oEySpuTFCxfnFho3hYnOVbgH5lC0B2ULw==
            got:    sha512-EqHeE9GnLC5sUZjoOheOG5Mlx8Ropzh8XIopsIVxYL5ROVFgI0hc6RCOJukaNfqCUqjywNWdRpGxzkbWaq2lfw==
```

There's something wrong with the hashes for some packages, at least on darwin.

Edit: tracked here https://github.com/dotnet/core/pull/9872#issuecomment-2888646897
