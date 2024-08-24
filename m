From: "overtoneblue" <overtoneblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] KDE Gear 24.08
Date: Sat, 24 Aug 2024 08:44:59 +0000
Message-ID: <336548.c2308214025@nixpkgs.nixlore.dev>
In-Reply-To: <336548@nixpkgs.nixlore.dev>
References: <336548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336548#issuecomment-2308214025
X-GitHub-Login: overtoneblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I thought as well, I tried adding gst-plugins to the buildInputs and wrapGAppsHook3 to nativeBuildInputs, tried adding dontWrapGApps= true as well. I believe https://github.com/NixOS/nixpkgs/pull/271922 changed the default backend for qtmultimedia to ffmpeg, there is mention of overriding to enable gstreamer I believe? but I can't really decipher if thats what is required here or how to do it. Still trying to see if I can get it working tonight, appreciate the ideas.
