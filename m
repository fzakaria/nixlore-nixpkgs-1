From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixVersions.git: 2025-04-07 -> 2025-04-09
Date: Sun, 27 Apr 2025 19:08:01 +0000
Message-ID: <397488.c2833597934@nixpkgs.nixlore.dev>
In-Reply-To: <397488@nixpkgs.nixlore.dev>
References: <397488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397488#issuecomment-2833597934
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passthru tests seem to fail with this according to ofborg:

```
error: builder for '/nix/store/9vv9a0pw6g5h4d0jnhrjin1mparpal4m-nix-src-version.drv' failed with exit code 1;
       last 3 log lines:
       > Version in nix nix expression: 2.29pre20250409_e76bbe41
       > Version in nix.src: 2.29.0
       > Version mismatch!
```
