From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeline: 2.1.1 -> 2.5.0
Date: Sun, 15 Jun 2025 04:25:30 +0000
Message-ID: <416599.c2973485940@nixpkgs.nixlore.dev>
In-Reply-To: <416599@nixpkgs.nixlore.dev>
References: <416599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416599#issuecomment-2973485940
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416599`
Commit: `0fc971589d9ff21233c7e4b8bbe64ecf6cbacb2f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pipeline
```
source> building '/nix/store/7ziqdqa9smq8ila303syqk6gs3df27wh-source.drv'
source>
source> trying https://gitlab.com/api/v4/projects/schmiddi-on-mobile%2Fpipeline/repository/archive.tar.gz?sha=v2.4.1
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
source> Warning: left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
```
