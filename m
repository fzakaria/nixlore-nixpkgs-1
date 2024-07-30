From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sequoia-sq
Date: Tue, 30 Jul 2024 16:25:05 +0000
Message-ID: <331093.c2258741286@nixpkgs.nixlore.dev>
In-Reply-To: <331093@nixpkgs.nixlore.dev>
References: <331093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331093#issuecomment-2258741286
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #331099

The checkPhase still fails with this PR applied, but it is a different error:
```
command=`cd "/build/.tmp0lUbIe" && SQ_CERT_STORE="/build/.tmp0lUbIe/cert-store" SQ_KEY_STORE="/build/.tmp0lUbIe/key-store" "/build/source/target/x86_64-unknown-linux-gnu/release/sq" "key" "generate" "--userid" "Alice <alice@example.org>"`
code=1
stdout=""
stderr=```
Error: While creating /homeless-shelter/.local/share/sequoia/revocation-certificates
Caused by:
    Permission denied (os error 13)
```

https://garnix.io/commit/bfb245cba346be48e93a44e9553fbd43e6bbe721
