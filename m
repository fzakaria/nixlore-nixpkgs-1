From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] taler: 0.14 -> 1.0
Date: Thu, 29 May 2025 08:29:06 +0000
Message-ID: <406967.c2918697321@nixpkgs.nixlore.dev>
In-Reply-To: <406967@nixpkgs.nixlore.dev>
References: <406967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406967#issuecomment-2918697321
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

- Drop the `tests/taler: mark as broken` commit (since I fixed the tests and will open a followup PR for that)
- Bump components to the latest version:
  - taler-exchange: 1.0.0 -> 1.0.4
  - taler-merchant: 1.0.0 -> 1.0.1
  - taler-wallet-core: 1.0.0 -> 1.0.12
  - libeufin: 1.0.0 -> 1.0.2
- Add NGI team to all components (forgot to do this last time)
