From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2024.4.0 -> 2024.4.5
Date: Sun, 14 Apr 2024 09:59:26 +0000
Message-ID: <303503.r1999536362@nixpkgs.nixlore.dev>
In-Reply-To: <303503@nixpkgs.nixlore.dev>
References: <303503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303503#pullrequestreview-1999536362
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
unpacking source archive /private/tmp/nix-build-source.drv-1/v2024.4.4.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/fhrwyzincs29ic4g4vp0wx29ly5991x8-source.drv':
         specified: sha256-3Wjh07J2GkgVHPR74YcB7r1A04kfRzc/tq4FfKTGX3E=
            got:    sha256-u1lls9x7x5Q8Exezkv2GhveeX9WAp6gZhx6oneJBDpY=
```

Seems like the hash of the source is different in both darwin jobs.
The same happens on my local darwin machine, but the linux one works.

This is extremely confusing. Why would source hash depend on the platform? Any ideas?
