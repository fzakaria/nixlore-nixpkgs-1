From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Sun, 12 Jan 2025 09:44:57 +0000
Message-ID: <372614.c2585663161@nixpkgs.nixlore.dev>
In-Reply-To: <372614@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#issuecomment-2585663161
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using it with `-platformtheme gtk3` gives me a GTK file picker under Plasma 6, instead of the native KDE one. So I guess this isn't something we should change in the package. 🤔

I think if you also set `GTK_USE_PORTAL=1`, you will get the KDE one. Though setting that variable is not recommended by upstream.
