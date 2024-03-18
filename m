From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nimdow: module updates
Date: Mon, 18 Mar 2024 00:31:34 +0000
Message-ID: <296479.c2002683622@nixpkgs.nixlore.dev>
In-Reply-To: <296479@nixpkgs.nixlore.dev>
References: <296479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296479#issuecomment-2002683622
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version test fails on darwin x86: https://github.com/NixOS/nixpkgs/pull/296479/checks?check_run_id=22757547826

```
building '/nix/store/5sn0iihbw09lc7yy95rklpg6dbmbj3qq-nimdow-0.7.37-test-version.drv'...
nimdow --version returned a non-zero exit code.
could not load: libXft.so
(compile with -d:nimDebugDlOpen for more information)
error: builder for '/nix/store/5sn0iihbw09lc7yy95rklpg6dbmbj3qq-nimdow-0.7.37-test-version.drv' failed with exit code 1;
       last 3 log lines:
       > nimdow --version returned a non-zero exit code.
       > could not load: libXft.so
       > (compile with -d:nimDebugDlOpen for more information)
       For full logs, run 'nix log /nix/store/5sn0iihbw09lc7yy95rklpg6dbmbj3qq-nimdow-0.7.37-test-version.drv'.
```
