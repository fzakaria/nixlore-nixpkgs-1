From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Thu, 10 Oct 2024 16:03:38 +0000
Message-ID: <336465.c2405513961@nixpkgs.nixlore.dev>
In-Reply-To: <336465@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#issuecomment-2405513961
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure it makes sense to keep the current status quo where we pinned it explicitly to 18 because `libclc` was broken. It was `llvmPackages_latest.libclc` before that, which may be inconsistent but at least won’t bitrot if we don’t get around to making it make more sense soon.
