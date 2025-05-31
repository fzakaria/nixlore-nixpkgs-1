From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory: 0.3.4 -> v1.1.0
Date: Sat, 31 May 2025 02:40:44 +0000
Message-ID: <403778.c2924055389@nixpkgs.nixlore.dev>
In-Reply-To: <403778@nixpkgs.nixlore.dev>
References: <403778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403778#issuecomment-2924055389
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403778`
Commit: `d48a686443eadb776b83677c96ead80c87f40613`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ory
```
source> trying https://github.com/ory/cli/archive/refs/tags/vv1.1.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
source> Warning: left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
```
the source url has a double v prefix.
