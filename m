From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmpc: 0.2.1 -> 0.4.0
Date: Sat, 31 Aug 2024 03:44:46 +0000
Message-ID: <334026.c2322753203@nixpkgs.nixlore.dev>
In-Reply-To: <334026@nixpkgs.nixlore.dev>
References: <334026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334026#issuecomment-2322753203
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build error on Darwin:

```
rmpc>   = note: ld: framework not found IOKit
```
