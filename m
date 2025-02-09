From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] megatools: 1.11.1 -> 1.11.4
Date: Sun, 09 Feb 2025 13:58:22 +0000
Message-ID: <380603.c2646315342@nixpkgs.nixlore.dev>
In-Reply-To: <380603@nixpkgs.nixlore.dev>
References: <380603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380603#issuecomment-2646315342
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed in my aarch64-darwin environment.

```
error: builder for '/nix/store/h9c281w2aagfj14p1yivdpbzy7qgb189-megatools.drv' failed with exit code 1;
       last 7 log lines:
       > exporting https://xff.cz/git/megatools (rev 1.11.3) into /nix/store/4bmgm2zv80lk3hcvw3g8717bqxrqwy88-megatools
       > Initialized empty Git repository in /nix/store/4bmgm2zv80lk3hcvw3g8717bqxrqwy88-megatools/.git/
       > fatal: unable to access 'https://xff.cz/git/megatools/': TLS connect error: error:80000002:system library::No such file or directory
       > fatal: unable to access 'https://xff.cz/git/megatools/': TLS connect error: error:80000002:system library::No such file or directory
       > fatal: unable to access 'https://xff.cz/git/megatools/': TLS connect error: error:80000002:system library::No such file or directory
       > fatal: unable to access 'https://xff.cz/git/megatools/': TLS connect error: error:80000002:system library::No such file or directory
       > Unable to checkout refs/tags/1.11.3 from https://xff.cz/git/megatools.
       For full logs, run 'nix-store -l /nix/store/h9c281w2aagfj14p1yivdpbzy7qgb189-megatools.drv'.
error: 1 dependencies of derivation '/nix/store/0xpdp84bb5jrsqi5lznmrpvyvrdijjfz-megatools-1.11.3.drv' failed to b
```
