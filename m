From: "ewancg" <ewancg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teamspeak_client: add ts3Plugins support, ts3-crosstalk: init at 1.6.3.111601-unstable-2024-04-22
Date: Tue, 21 Oct 2025 03:13:05 +0000
Message-ID: <305852.c3424505529@nixpkgs.nixlore.dev>
In-Reply-To: <305852@nixpkgs.nixlore.dev>
References: <305852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305852#issuecomment-3424505529
X-GitHub-Login: ewancg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering what would stop us from using patchelf on the binaries in the existing .ts3_plugin files downloadable from myteamspeak.com. There's no straightforward way to package them (it seems the website serves the download as a blob and there is no persistent download URL), but even having them locally in your config could beat having to compile the plugin from scratch.

Also, bump.
