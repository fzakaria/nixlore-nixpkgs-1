From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: pass --enable-wayland-ime to electron under wayland session with NIXOS_OZONE_WL=1
Date: Mon, 03 Jun 2024 21:35:57 +0000
Message-ID: <316993.c2146166383@nixpkgs.nixlore.dev>
In-Reply-To: <316993@nixpkgs.nixlore.dev>
References: <316993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316993#issuecomment-2146166383
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if instead of introducing this argument which could be a bit of extra work in the future if we need to remove, we should just copy vesktop and always add the wayland ime flag...
