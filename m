From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilv: add meson options to include Nix and NixOS specific paths for the default lv2 plugin search
Date: Fri, 11 Oct 2024 18:11:24 +0000
Message-ID: <346713.c2407907190@nixpkgs.nixlore.dev>
In-Reply-To: <346713@nixpkgs.nixlore.dev>
References: <346713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346713#issuecomment-2407907190
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs to go through staging, but otherwise this looks good to me.

Thanks for looking into this PR!

Do I need to do anything?

running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` is not practical on a private machine, its way too much that wants to be build.

I also tested this with ardour 8.8 (which is now already merged), and it did work as expected.


---

Ok, I think with staging you mean the https://github.com/NixOS/nixpkgs/tree/staging-next branch
