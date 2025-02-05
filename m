From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.11] traefik: 3.2.1 -> 3.3.3
Date: Wed, 05 Feb 2025 11:04:15 +0000
Message-ID: <376994.c2636418795@nixpkgs.nixlore.dev>
In-Reply-To: <376994@nixpkgs.nixlore.dev>
References: <376994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376994#issuecomment-2636418795
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex this breaks evaluation:

```
       error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
         - CGO_ENABLED: in `env`: 0; in derivation arguments: 1
```

Also in CI: https://github.com/NixOS/nixpkgs/actions/runs/13155154532/job/36710538512?pr=379557
