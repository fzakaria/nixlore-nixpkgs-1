From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Sun, 04 May 2025 04:09:36 +0000
Message-ID: <400661.c2848992571@nixpkgs.nixlore.dev>
In-Reply-To: <400661@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#issuecomment-2848992571
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this pr, I have desired to be able to run this for about 8 or so months now and was never able to get it to work myself.
Also, stylix breaks this package, the `QT_STYLE_OVERRIDE` env var is set to kvantum, which for whatever reason panics both plex-htpc, as well as plex-desktop.
Setting it to `"default"` worked for me.
