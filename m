From: "puqeko" <puqeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: add missing deps for update-smart-drivedb
Date: Sun, 07 Jan 2024 03:02:33 +0000
Message-ID: <279178.c1879922491@nixpkgs.nixlore.dev>
In-Reply-To: <279178@nixpkgs.nixlore.dev>
References: <279178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279178#issuecomment-1879922491
X-GitHub-Login: puqeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `nixpkgs-review`

```
{
    "blacklisted": [],
    "broken": [],
    "built": [
        "check_smartmon",
        "python310Packages.pysmart",
        "python310Packages.pysmart.dist",
        "python311Packages.pysmart",
        "python311Packages.pysmart.dist",
        "smartmontools"
    ],
    "extra-nixpkgs-config": null,
    "failed": [],
    "non-existent": [],
    "pr": 279178,
    "system": "x86_64-darwin",
    "tests": []
}
```

Different package `check_smartmon` fails on MacOS but so does the latest version. Seems to be a different issue.

Running `update-smart-drivedb` now gives `./update-smart-drivedb: drivedb.h: download failed (curl: exit 23)` indicating curl can't write to the location it wants

I'm not sure how best to proceed from here
