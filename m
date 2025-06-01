From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: release-20231010 -> release-20250330, init bleed, add updateScript
Date: Sun, 01 Jun 2025 13:13:41 +0000
Message-ID: <395209.c2927215767@nixpkgs.nixlore.dev>
In-Reply-To: <395209@nixpkgs.nixlore.dev>
References: <395209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395209#issuecomment-2927215767
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a good reason to have both releases at the same time? it's explicitly frowned upon https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning

It's a bit of a relict from the old `openra` packaging (`openraPackages_2019`). And I feel like it makes sense in this specific case, since `openra` has multiple release channels available (`bleed`, `release`, sometimes they also also run `devtest`), and users may want to use different versions.

If you want to propose some other way to structure this package, while keeping the ability to manage multiple release channels, I'm open for suggestions.
