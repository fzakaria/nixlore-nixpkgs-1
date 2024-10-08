From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Rename macos-builder.nix -> nix-builder-vm.nix
Date: Tue, 08 Oct 2024 11:03:39 +0000
Message-ID: <347255.r2354148757@nixpkgs.nixlore.dev>
In-Reply-To: <347255@nixpkgs.nixlore.dev>
References: <347255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347255#pullrequestreview-2354148757
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I've been wanting to make this change for a while. I'm fairly sure cross-arch support should work, so I think it should just work for running an `aarch64-linux` builder on `x86_64-linux` without much extra code

Reviewed-by: Enzime <Enzime@users.noreply.github.com>
