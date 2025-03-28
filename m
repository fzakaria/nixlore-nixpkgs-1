From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Fri, 28 Mar 2025 10:30:53 +0000
Message-ID: <393509.c2760883626@nixpkgs.nixlore.dev>
In-Reply-To: <393509@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#issuecomment-2760883626
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not communicate the intent behind the new packaging. The point was for this to support [RFC 134](https://github.com/NixOS/rfcs/blob/master/rfcs/0134-nix-store-layer.md), so if we merge this we'll have to get back to that, perhaps without the vendoring.
