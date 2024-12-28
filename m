From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: fix build
Date: Sat, 28 Dec 2024 10:22:41 +0000
Message-ID: <368507.r2524694507@nixpkgs.nixlore.dev>
In-Reply-To: <368507@nixpkgs.nixlore.dev>
References: <368507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368507#pullrequestreview-2524694507
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* Changes look good.
* Tested `hplipWithPlugin` on x86-64 with a HP LaserJet 1000 printer, after merging with [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/634fd46801442d760e09493a794c4f15db2d0cbb): Package builds fine, NixOS loads firmware into printer as soon as printer is connected via USB, prints beautiful test page.

Some references:

* The PR likely fixes ~~https://github.com/NixOS/nixpkgs/pull/368507~~ https://github.com/NixOS/nixpkgs/issues/217291
* Other distros also [suffer from this problem](https://lists.nongnu.org/archive/html/guix-commits/2024-12/msg02613.html) and apply [similar fixes](https://lists.nongnu.org/archive/html/guix-commits/2024-12/msg01805.html)

---

edit: wrong issue link

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
