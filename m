From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 35.0 -> 36.0
Date: Thu, 02 Nov 2023 22:36:15 +0000
Message-ID: <265051.r1711355321@nixpkgs.nixlore.dev>
In-Reply-To: <265051@nixpkgs.nixlore.dev>
References: <265051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265051#pullrequestreview-1711355321
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested using `nix run github:astro/microvm.nix\#cloud-hypervisor-example-with-tap --override-input nixpkgs github:alyssais/nixpkgs/cloud-hypervisor-36.0`

I am really glad I still have the code for pre-30.0 parameter syntax.

Reviewed-by: astro <astro@users.noreply.github.com>
