From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update docling
Date: Fri, 07 Feb 2025 01:34:06 +0000
Message-ID: <379596.c2641685151@nixpkgs.nixlore.dev>
In-Reply-To: <379596@nixpkgs.nixlore.dev>
References: <379596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379596#issuecomment-2641685151
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures here are not due to this patch but because `typer` was bumped recently, and now it fails as
```
Checking runtime dependencies for docling_core-2.17.1-py3-none-any.whl
  - typer<0.13.0,>=0.12.5 not satisfied by version 0.15.1
```
