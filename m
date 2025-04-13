From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/nix-parse-v2: also check parseability with Nix 2.3
Date: Sun, 13 Apr 2025 21:01:15 +0000
Message-ID: <398122.c2800122301@nixpkgs.nixlore.dev>
In-Reply-To: <398122@nixpkgs.nixlore.dev>
References: <398122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398122#issuecomment-2800122301
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feels a bit uneasy to have a Nix version that not longer receives security updates running in

```
on:
  pull_request_target:
```
