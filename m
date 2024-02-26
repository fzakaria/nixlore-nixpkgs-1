From: "lxsameer" <lxsameer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackage_17.mlir: cmake files are broken
Date: Mon, 26 Feb 2024 14:11:54 +0000
Message-ID: <291408.c1964239299@nixpkgs.nixlore.dev>
In-Reply-To: <291408@nixpkgs.nixlore.dev>
References: <291408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291408#issuecomment-1964239299
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your bug report. I have to double-check this, but as you suggested, it seems that it should use the `lib` or `out` instead of the `dev` output. I'll check it later and fix it.
