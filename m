From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: use major version to target upgrade stream
Date: Wed, 04 Dec 2024 20:54:11 +0000
Message-ID: <356593.c2518539725@nixpkgs.nixlore.dev>
In-Reply-To: <356593@nixpkgs.nixlore.dev>
References: <356593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356593#issuecomment-2518539725
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"\." means the "." in `nix`:

```
nix-repl> "\."
"."

nix-repl> "."
"."

nix-repl> "\\."
"\\."
```

Proposed a possible change as:
- https://github.com/NixOS/nixpkgs/pull/361871
