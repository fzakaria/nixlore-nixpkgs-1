From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-contract: 2.3.2 -> 2.4.0
Date: Mon, 02 Jun 2025 13:52:07 +0000
Message-ID: <406278.c2930843032@nixpkgs.nixlore.dev>
In-Reply-To: <406278@nixpkgs.nixlore.dev>
References: <406278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406278#issuecomment-2930843032
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have `netbox_4_1` and `netbox_4_2` right now. With the current setup, plugins won't work with both of them, right?

The primarily problem is that there were changes in the plugin system of netbox. Due to breaking changes in 4.3 I'm not sure if this is going to work for these versions.

I'd prefer a solution where plugins are also versioned in any way, so that a netbox plugin can be loaded for the supported  netbox version e.g. using an option in the services.netbox module.
