From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concurrently: move out of nodePackages
Date: Mon, 05 Aug 2024 15:32:13 +0000
Message-ID: <332449.r2219307998@nixpkgs.nixlore.dev>
In-Reply-To: <332449@nixpkgs.nixlore.dev>
References: <332449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332449#pullrequestreview-2219307998
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM - tested it with 

```bash
nix run github:dotlambda/nixpkgs?ref=concurrently#concurrently -- --help
```

Reviewed-by: jpetrucciani <jpetrucciani@users.noreply.github.com>
