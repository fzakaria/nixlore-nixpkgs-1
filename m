From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cleanlab: fix build by patching numpy2 incompatibilities
Date: Wed, 08 Jan 2025 10:00:18 +0000
Message-ID: <372059.c2577265592@nixpkgs.nixlore.dev>
In-Reply-To: <372059@nixpkgs.nixlore.dev>
References: <372059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372059#issuecomment-2577265592
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, for me `nix-review` complains...

```bash
[...]
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: builder for '/nix/store/sgliknp275f2f6fjzhgcilj5w7yn1a9s-numpy2-compatibility.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/cleanlab/cleanlab/pull/1224/commits/e43e1dafcddf97d19f9f30b4ae1df6fedb89e4d7.patch
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 406
       > error: cannot download numpy2-compatibility from any mirror
       For full logs, run 'nix-store -l /nix/store/sgliknp275f2f6fjzhgcilj5w7yn1a9s-numpy2-compatibility.drv'.
error: 1 dependencies of derivation '/nix/store/xbkwb99pfxmgk7igg9yqgjapf8j64n1p-python3.12-cleanlab-2.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0r95bc3fiqdmjrg8m81vy45yplp7fwg4-review-shell.drv' failed to build
```
