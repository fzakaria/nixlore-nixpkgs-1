From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 12:10:18 +0000
Message-ID: <263462.c1780987239@nixpkgs.nixlore.dev>
In-Reply-To: <263462@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#issuecomment-1780987239
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about `systemd-sysupdate-appliance.nix` then?

I called it `image-based-appliance` because that's the differentiating factor between our approaches in my mind. If you do image based updates, you do not need Nix.
