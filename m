From: "haze" <haze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix native compilaton on Darwin
Date: Thu, 12 Dec 2024 05:53:24 +0000
Message-ID: <361752.c2537877121@nixpkgs.nixlore.dev>
In-Reply-To: <361752@nixpkgs.nixlore.dev>
References: <361752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361752#issuecomment-2537877121
X-GitHub-Login: haze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@antifuchs How were you able to get this to work? I can confirm that my `native-comp-driver-options` contains the `lib` path included by this change, but I still get the compilation errors:

https://github.com/user-attachments/assets/1f533ae4-0f8c-486d-97a4-8386287bfee4

EDIT: I just checked, and `/nix/store/...libSystem-B/{lib,bin}` is empty.
