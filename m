From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 06:47:19 +0000
Message-ID: <309100.c2099859528@nixpkgs.nixlore.dev>
In-Reply-To: <309100@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#issuecomment-2099859528
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn... Another a hash mismatch in ofborg:

```
error: hash mismatch in fixed-output derivation '/nix/store/z59ba5lgklsrfjc7rvvh0lfxy70lyb3c-astro-language-server-pnpm-deps-2.9.0.drv':
         specified: sha256-S4CGTnXyY1ICU801hAOQpc0MBNPulkJVBctlao5XPfY=
            got:    sha256-Y6CPjZZrIgMpu54511G3EXOuSfJ/nTS8fLYQmhQaT4g=
```

I wonder what @Scrumplex will think about it.. @pyrox0 could you run please

```
nix build --rebuild .#astro-language-server.pnpm-deps
```

And/Or somehow try to find the culprit for the hash difference?
