From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: do not quote $@ into a single argument
Date: Fri, 18 Apr 2025 15:37:34 +0000
Message-ID: <399432.c2815664940@nixpkgs.nixlore.dev>
In-Reply-To: <399432@nixpkgs.nixlore.dev>
References: <399432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399432#issuecomment-2815664940
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is incorrect syntax and it causes problems when extra whitespace is in `$@`. Fixing a problem now that is visible will save other people from fixing problems that are invisible later.
