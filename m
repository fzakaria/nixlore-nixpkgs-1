From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Sat, 30 Nov 2024 09:14:02 +0000
Message-ID: <359704.c2508896666@nixpkgs.nixlore.dev>
In-Reply-To: <359704@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#issuecomment-2508896666
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg used to count new packages as rebuilds too: (taken from a run in #356529)
```
{
  "attrdiff": {
    "added": [
      "siketyan-ghr"
    ],
    "removed": [],
    "changed": []
  },
  "rebuildsByKernel": {},
  "rebuildCountByKernel": {
    "linux": 0,
    "darwin": 0
  },
  "labels": [
    "10.rebuild-linux: 0",
    "10.rebuild-darwin: 0"
  ]
}
```
