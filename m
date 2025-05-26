From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox-documents & netbox-floorplan-plugin: fails to launch for netbox
Date: Mon, 26 May 2025 15:35:59 +0000
Message-ID: <385193.c2910122299@nixpkgs.nixlore.dev>
In-Reply-To: <385193@nixpkgs.nixlore.dev>
References: <385193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385193#issuecomment-2910122299
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

documents plugin should work with all available versions

Due to the fact, that we currently have no plugin version selection for different versions of netbox, plugins will always just work with the newest version.

See https://github.com/NixOS/nixpkgs/pull/312861#issuecomment-2265183831 for more information
