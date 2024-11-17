From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-im: aligning a selection of cells cause crash
Date: Sun, 17 Nov 2024 09:24:28 +0000
Message-ID: <335133.c2481072182@nixpkgs.nixlore.dev>
In-Reply-To: <335133@nixpkgs.nixlore.dev>
References: <335133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335133#issuecomment-2481072182
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to verify the commit on x86_64-linux.

On recent nixpkgs (`9g23szywla53rajzivcisxkiv415hwy0-sc-im-0.8.4`), sc-im dumps core when trying to align the cells. With this PR (`x6psi9sw54xyq2aa34k0p3ss1pxb8c4i-sc-im-0.8.4`), aligning works as expected.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 335133`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sc-im
