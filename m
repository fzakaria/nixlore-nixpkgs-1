From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-diode: init at 1.19.2
Date: Thu, 22 Oct 2026 17:27:09 +0000
Message-ID: <374361.c6346981706@nixpkgs.nixlore.dev>
In-Reply-To: <374361@nixpkgs.nixlore.dev>
References: <374361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374361#issuecomment-6346981706
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for packaging this and sorry for the previous summary comments focusing just on the code.

All good, it was a good reminder this pr still exists :D

> One more thing, I think you didn't have to rename the folder, i.e. I would opt for it to stay as netbox-diode-plugin or even netbox-diode as it's obvious, it's a plugin, being listed under netboxPlugins.

Not sure if `lib.packagesFromDirectoryRecursive` and especially the maintainers like it, but we can try if you'd like to. Since you seam to be interested in the package: Would you like to be also added as a maintainer?
