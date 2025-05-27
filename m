From: "ymstnt" <ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {,nixos/}pocket-id: 0.53.0 -> 1.1.0
Date: Tue, 27 May 2025 11:51:48 +0000
Message-ID: <411229.c2912226728@nixpkgs.nixlore.dev>
In-Reply-To: <411229@nixpkgs.nixlore.dev>
References: <411229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411229#issuecomment-2912226728
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've tested basic functionality, no issues whatsoever. The [migration guide](https://pocket-id.org/docs/setup/migrate-to-v1/) mentions everything that's needed to be changed in the config, including reverse proxy configuration for those who might be running it that way.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411229`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- pocket-id
