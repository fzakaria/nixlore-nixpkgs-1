From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Sun, 12 Jan 2025 16:02:20 +0000
Message-ID: <325545.c2585790758@nixpkgs.nixlore.dev>
In-Reply-To: <325545@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#issuecomment-2585790758
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine on darwin now that `onnxruntime` is fixed:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 325545`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- seagoat
- seagoat.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- seagoat
- seagoat.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- seagoat
- seagoat.dist
