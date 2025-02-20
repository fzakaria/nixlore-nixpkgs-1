From: "mikansoro" <mikansoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: add aarch64-darwin build, sandbox builds
Date: Thu, 20 Feb 2025 19:03:04 +0000
Message-ID: <383533.c2672418495@nixpkgs.nixlore.dev>
In-Reply-To: <383533@nixpkgs.nixlore.dev>
References: <383533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383533#issuecomment-2672418495
X-GitHub-Login: mikansoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 383533"`
```json
{
    "blacklisted": [],
    "broken": [],
    "built": [],
    "extra-nixpkgs-config": null,
    "failed": [],
    "non-existent": [],
    "pr": 383533,
    "system": "aarch64-darwin",
    "tests": []
}
```

@DataHearth I'm not too familiar with nixpkgs-review, should there be no builds listed when running against the PR? Running `nixpkgs-review rev HEAD` against my branch notes insomnia as built: 

```json
{
    "blacklisted": [],
    "broken": [],
    "built": [
        "insomnia"
    ],
    "extra-nixpkgs-config": null,
    "failed": [],
    "non-existent": [],
    "pr": null,
    "system": "aarch64-darwin",
    "tests": []
}
