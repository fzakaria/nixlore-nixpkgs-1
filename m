From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openapi-core: 0.18.1 -> 0.18.2
Date: Thu, 07 Dec 2023 13:49:39 +0000
Message-ID: <270338.r1770207996@nixpkgs.nixlore.dev>
In-Reply-To: <270338@nixpkgs.nixlore.dev>
References: <270338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270338#pullrequestreview-1770207996
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jsonschema-path` is already packaged as `jsonschema-spec`.
It has been renamed in 0.3.0.
https://github.com/p1c2u/jsonschema-path/releases/tag/0.3.0

```
❯ nom-build -A python311Packages.jsonschema-spec && tree result -d
Finished at 22:43:11 after 0s
/nix/store/all0bz7cnhhwi443rxkl1m612fbfsl2b-python3.11-jsonschema-spec-0.3.2
result
├── lib
│   └── python3.11
│       └── site-packages
│           ├── jsonschema_path
│           │   ├── __pycache__
│           │   └── handlers
│           │       └── __pycache__
│           └── jsonschema_path-0.3.2.dist-info
└── nix-support
```
