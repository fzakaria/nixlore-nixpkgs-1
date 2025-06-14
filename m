From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: alias to librewolf
Date: Sat, 14 Jun 2025 15:24:19 +0000
Message-ID: <416711.c2972831067@nixpkgs.nixlore.dev>
In-Reply-To: <416711@nixpkgs.nixlore.dev>
References: <416711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416711#issuecomment-2972831067
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an opinion here since I don't use the bin package. However, I fully agree with @LordGrimmauld's opinions here.

Improving our source build of librewolf would be highly appreciated but we can't just use upstream's build script as is. For instance, it downloads language packs from the internet and does some other actions we don't want. We would need to upstream a fix that would make it work for our build environment. Unfortunately I currently lack the resources to accomplish this.
