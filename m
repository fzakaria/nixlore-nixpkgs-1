From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd: skip PAM related checks as they are timing out
Date: Mon, 01 Apr 2024 23:42:51 +0000
Message-ID: <298491.c2030800017@nixpkgs.nixlore.dev>
In-Reply-To: <298491@nixpkgs.nixlore.dev>
References: <298491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298491#issuecomment-2030800017
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two failing tests are `79/513 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_any_finger_no_match` and `80/513 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_any_finger_match`, seems unrelated to this issue. I'm unable to reproduce them on current `nixos-unstable` (commit d8fe5e6c92d0)
