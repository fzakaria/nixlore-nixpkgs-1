From: "charlieegan3" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: 0.70.0 -> 1.1.0, matrix-authentication-service: 0.12.0 -> 0.13.0
Date: Thu, 06 Feb 2025 10:47:47 +0000
Message-ID: <374272.c2639468129@nixpkgs.nixlore.dev>
In-Reply-To: <374272@nixpkgs.nixlore.dev>
References: <374272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374272#issuecomment-2639468129
X-GitHub-Login: charlieegan3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checks seem to be ok after the rebase, I can also run the build locally now to completion:

```
nix build --no-link --print-out-paths -L .#matrix-authentication-service
```
