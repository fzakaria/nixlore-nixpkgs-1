From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boundary: 0.15.4 -> 0.17.1
Date: Tue, 20 Aug 2024 23:18:40 +0000
Message-ID: <331913.c2299916771@nixpkgs.nixlore.dev>
In-Reply-To: <331913@nixpkgs.nixlore.dev>
References: <331913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331913#issuecomment-2299916771
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 331913` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- boundary

The `installCheckPhase` fails on Darwin though if sandbox is enabled:
```
panic: open /etc/protocols: operation not permitted
```
