From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python314: address CVE-2025-4517, CVE-2025-4330, CVE-2025-4138, CVE-2024-12718, CVE-2025-4435
Date: Mon, 09 Jun 2025 15:17:45 +0000
Message-ID: <415331.c2956107738@nixpkgs.nixlore.dev>
In-Reply-To: <415331@nixpkgs.nixlore.dev>
References: <415331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415331#issuecomment-2956107738
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415331`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python314 <https://gist.github.com/natsukium/8c7df95a3896c71ff58778efbdb4931a>
- python314.debug <https://gist.github.com/natsukium/92535c7d568532bb5f4989370b2a1766>
- python314FreeThreading <https://gist.github.com/natsukium/73ae40757c825a1bb50412f1e7579e34>
- python314FreeThreading.debug <https://gist.github.com/natsukium/fbe06320336d3e9791923d98c63a57b4>
- python314Full <https://gist.github.com/natsukium/e64e7508ad057e525eb56620d56f8bb1>
- python314Full.debug <https://gist.github.com/natsukium/10f42e608a338e5c3db8ec3f49418242>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python314 <https://gist.github.com/natsukium/d5d79db40b4099b6f0c4ae4d1f06c8ed>
- python314.debug <https://gist.github.com/natsukium/a5eb6b28fe977b13bae066293728afc6>
- python314FreeThreading <https://gist.github.com/natsukium/d6e75f183a0fa3ae17ab216494d74c3f>
- python314FreeThreading.debug <https://gist.github.com/natsukium/8cd67866aa592d99f7d56a12e58a551a>
- python314Full <https://gist.github.com/natsukium/96e9b047d9305c9b90f8ce920306061c>
- python314Full.debug <https://gist.github.com/natsukium/872293d3581301501b3ebb5702f577a6>

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- python314 <https://gist.github.com/natsukium/00fcfb2ec8f2346921219cf1cea9201c>
- python314FreeThreading <https://gist.github.com/natsukium/3b1360b912eadb5432fef35840fd345c>
- python314Full <https://gist.github.com/natsukium/2541bf0aa3fa67ed1bffb8e68826c77b>

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- python314 <https://gist.github.com/natsukium/e0181b10b93637552cd4a338db7829ce>
- python314FreeThreading <https://gist.github.com/natsukium/b7aaaf7bfe4362bba8b812b54940b64d>
- python314Full <https://gist.github.com/natsukium/65432b1e56ed797ef06bc8f19f4d2bc3>
