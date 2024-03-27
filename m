From: "deifactor" <deifactor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireplumber: 0.4.17 -> 0.5.0
Date: Wed, 27 Mar 2024 03:04:48 +0000
Message-ID: <278760.c2021836925@nixpkgs.nixlore.dev>
In-Reply-To: <278760@nixpkgs.nixlore.dev>
References: <278760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278760#issuecomment-2021836925
X-GitHub-Login: deifactor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this also [changes how configuration works](https://pipewire.pages.freedesktop.org/wireplumber/daemon/configuration/conf_file.html), moving away from lua and towards SPA-JSON.
