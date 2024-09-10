From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Tue, 10 Sep 2024 20:50:34 +0000
Message-ID: <341028.c2341987059@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2341987059
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO, the right way would be to have Qt plugins configurable via a NixOS module, to have global set of plugins for any application, just like Qt expects it to be.

@K900 aren't we already doing this with KDE (indirectly via `systemPackages` and our _search for qt plugins from a path derived from PATH patch_), can we expand that approach to all desktop envs?
