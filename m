From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sun, 08 Dec 2024 02:03:47 +0000
Message-ID: <362844.c2525378937@nixpkgs.nixlore.dev>
In-Reply-To: <362844@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#issuecomment-2525378937
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  not sure if this PR has the same issue

this PR seems to handle https://github.com/NixOS/nixpkgs/actions/runs/12178480057 correctly (master marks darwin as 0 builds). so that's good!.

```json
{
  "attrdiff": {
    "added": [
      "netris"
    ],
    "changed": [
      "netris"
    ],
    "removed": []
  },
  "labels": {
    "darwin": "10.rebuild-darwin: 1-10",
    "linux": "10.rebuild-linux: 1-10"
  },
  "rebuildCountByKernel": {
    "darwin": 1,
    "linux": 1
  },
  "rebuildsByKernel": {
    "darwin": [
      "netris"
    ],
    "linux": [
      "netris"
    ]
  }
}
```
