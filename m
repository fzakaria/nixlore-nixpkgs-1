From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-install-tools: enable flakes when using nixos-generate-config --flake
Date: Mon, 07 Jul 2025 00:09:07 +0000
Message-ID: <423058.c3043161143@nixpkgs.nixlore.dev>
In-Reply-To: <423058@nixpkgs.nixlore.dev>
References: <423058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423058#issuecomment-3043161143
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I figured out why the second test was failing, it's because the test overrides the n-g-c template, see 3be9d45599ec12fbc828b3cfd198d6759b61be6c

How do you think it's best to test this entire changeset? If you have any suggestions, let me know. Thanks.

In the mean time I can build an ISO, install it to a VM, and try to replicate the exact issue as described. I can test installing with/without n-g-c --flake before and after the change.
