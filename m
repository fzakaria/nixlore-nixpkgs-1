From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] wasmtime: 20.0.2 -> 21.0.2
Date: Fri, 11 Oct 2024 17:35:22 +0000
Message-ID: <347618.r2363289913@nixpkgs.nixlore.dev>
In-Reply-To: <347618@nixpkgs.nixlore.dev>
References: <347618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347618#pullrequestreview-2363289913
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changelog is okay for a backport. It works as expected.

Fixes GHSA-q8hx-mm92-4wvg and GHSA-7qmx-3fpx-r45m (CVE-2024-47813).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347618`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- wasmtime
- wasmtime.dev

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
