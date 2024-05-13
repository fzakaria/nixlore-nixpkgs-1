From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jcef-jetbrains: 675 ->767
Date: Mon, 13 May 2024 17:23:01 +0000
Message-ID: <309447.c2108323858@nixpkgs.nixlore.dev>
In-Reply-To: <309447@nixpkgs.nixlore.dev>
References: <309447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309447#issuecomment-2108323858
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just took a look at this due to also needing jcef updated for Writerside. Picking at the code changes i don't entirely get why the changes to `pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix` are in here, they seem very unrelated to jcef and is probably what is causing a whole bunch of packages to want to be rebuild. 

From personal experience due to the number of rebuilds that will be triggered this probably need to target the `staging` branch instead. :)

Other than they, I can also verify that at least the jcef parts works as a "review" :)
