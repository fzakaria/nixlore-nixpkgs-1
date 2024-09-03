From: "gdw2vs" <gdw2vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima fault when using docker template with go < 1.23.0
Date: Tue, 03 Sep 2024 17:28:46 +0000
Message-ID: <339296.c2327066044@nixpkgs.nixlore.dev>
In-Reply-To: <339296@nixpkgs.nixlore.dev>
References: <339296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339296#issuecomment-2327066044
X-GitHub-Login: gdw2vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build the binaries on my host with go v1.22.0 (e.g. clone the repo, run `make`), the resulting binaries also produce the same stack trace.  

But, when I build with go v1.23.0, the resulting binaries work.

Although I'm learning, I don't know how to tweak the lima derivation to always build with go > 1.23.x.

(I tried this approach after seeing [this line](https://github.com/lima-vm/lima/blob/master/.github/workflows/release.yml#L33) in the lima github actions.  I was looking for possible differences to how the official binary is build and how nix might be building it).
