From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/84] home-assistant: 2025.4.4 -> 2025.5.0
Date: Wed, 07 May 2025 18:36:56 +0000
Message-ID: <404653.c2859834833@nixpkgs.nixlore.dev>
In-Reply-To: <404653@nixpkgs.nixlore.dev>
References: <404653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404653#issuecomment-2859834833
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages can't be updated because they cause mass rebuilds:
```
┏━━━━━━━━━━━━━━━━┳━━━━━━━━━┳━━━━━━━━┓
┃ Package        ┃ Current ┃ Wanted ┃
┡━━━━━━━━━━━━━━━━╇━━━━━━━━━╇━━━━━━━━┩
│ aiobotocore    │ 2.19.0  │ 2.21.1 │
│ aiodns         │ 3.2.0   │ 3.3.0  │
│ beautifulsoup4 │ 4.12.3  │ 4.13.3 │
│ boto3          │ 1.36.21 │ 1.37.1 │
│ botocore       │ 1.36.21 │ 1.37.1 │
│ pillow         │ 11.2.0  │ 11.2.1 │
└────────────────┴─────────┴────────┘
```

* https://github.com/NixOS/nixpkgs/pull/396420
* https://github.com/NixOS/nixpkgs/pull/404517
* https://github.com/NixOS/nixpkgs/pull/404684
* https://github.com/NixOS/nixpkgs/pull/405016
