From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: 0-unstable-2024-08-01 -> 0-unstable-2024-08-19
Date: Wed, 21 Aug 2024 14:44:43 +0000
Message-ID: <336259.r2251023983@nixpkgs.nixlore.dev>
In-Reply-To: <336259@nixpkgs.nixlore.dev>
References: <336259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336259#pullrequestreview-2251023983
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Can be another PR, but while we are at it, could you change

```
  ATTIC_DISTRIBUTOR = "attic";
```

to `"nixpkgs"` instead?

Reviewed-by: zhaofengli <zhaofengli@users.noreply.github.com>
