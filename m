From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Tue, 04 Jun 2024 11:19:46 +0000
Message-ID: <316248.c2147280767@nixpkgs.nixlore.dev>
In-Reply-To: <316248@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#issuecomment-2147280767
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice!
> 
> I'm wondering if adding something similar to
> 
> https://github.com/NixOS/nixpkgs/blob/3e1b36a7403a800db3d7072d9acb1c953aa9d520/pkgs/servers/honk/default.nix#L53
> 
> in `open-webui` pkg would be a good idea. WDYT ?

Good idea! added it.

Run the `nixosTest`:
```sh
nix run github:shivaraj-bh/nixpkgs/open-webui#open-webui.tests.open-webui
```

Lot of `open-webui`’s in that command :laughing:
