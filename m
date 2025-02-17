From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: init
Date: Mon, 17 Feb 2025 08:04:08 +0000
Message-ID: <376100.r2620278951@nixpkgs.nixlore.dev>
In-Reply-To: <376100@nixpkgs.nixlore.dev>
References: <376100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376100#pullrequestreview-2620278951
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

It's still missing switching to NetBox 4.2 when `stateVersion >= 25.05` in the NixOS modules, here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/netbox.nix#L93-L106

After that I think we should be good to go!
