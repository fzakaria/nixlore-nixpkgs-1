From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh got broken by Nix 2.25 or 2.26
Date: Fri, 12 Sep 2025 14:56:02 +0000
Message-ID: <400784.c3285614430@nixpkgs.nixlore.dev>
In-Reply-To: <400784@nixpkgs.nixlore.dev>
References: <400784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400784#issuecomment-3285614430
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the error messages:

Original:
```
error: access to absolute path '/nix' is forbidden in restricted mode
```

```
error: access to absolute path '/home/myhomedir/.local' is forbidden in restricted mode
```

I wonder what's going on here.

Is this still the exact same error between both your machines? Or does the NixOS machine show `/nix` as the path and the MacOS machine shows `/home/.../.local` or so?
