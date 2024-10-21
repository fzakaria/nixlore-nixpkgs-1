From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Mon, 21 Oct 2024 03:40:16 +0000
Message-ID: <348479.c2425504628@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#issuecomment-2425504628
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They solved the `lisp-modules` issue. Now the `k8sgpt` package builds fine.

See build log file: [k8sgpt-x86_64-linux.log](https://github.com/user-attachments/files/17454664/k8sgpt-x86_64-linux.log)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348479`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k8sgpt
