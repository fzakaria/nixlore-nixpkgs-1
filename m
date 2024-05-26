From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 14:56:59 +0000
Message-ID: <298665.r2079642909@nixpkgs.nixlore.dev>
In-Reply-To: <298665@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#pullrequestreview-2079642909
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed together with @roberth at #ZurichZHF. I suggest to remove the `remapUrl` feature, because it's unnecessarily constraining remapping to the same site. Already for linking between the Nix/Nixpkgs/NixOS manuals I'd like to configure where these remapped URL contents can be found, and those should be different trees. I agree though that expressing this as `extraConfig` is tedious, and will merge a PR that models remapping appropriately at the Nix language layer.

PS: Met a @thomas-zahner (co-maintainer of lychee) today and exchanged ideas! Thanks for the great day.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
