From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] read-it-later: 0.5.0 -> 0.6.1
Date: Sun, 09 Feb 2025 16:15:53 +0000
Message-ID: <378926.c2646379944@nixpkgs.nixlore.dev>
In-Reply-To: <378926@nixpkgs.nixlore.dev>
References: <378926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378926#issuecomment-2646379944
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg complains about a failing hash:

```
error: hash mismatch in fixed-output derivation '/nix/store/n9ia46zn7q34rb42mh8ysqkni6hj2yn9-read-it-later-0.6.1-vendor-staging.drv':
         specified: sha256-75PSw3mdAiJ8YYwfALg1UKJ02BVMJ5Y6XSXyZ6v28Zs=
            got:    sha256-mn3Jl5XEHYbCCFjLd8TBqtZKEdevH95IWKdgHwAtXk0=
```
