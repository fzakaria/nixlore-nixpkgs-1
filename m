From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Mon, 13 Jan 2025 03:25:40 +0000
Message-ID: <372403.c2586107607@nixpkgs.nixlore.dev>
In-Reply-To: <372403@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#issuecomment-2586107607
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds fine, but I'm getting a "No GSettings schemas are installed on the system" error followed by a crash when trying to set the data and proton paths on first boot. Adding `wrapGAppsHook3` to `nativeBuildInputs` seems to fix it though!

Ah ! Thank you so much, I've been trying to fix that for a few weeks now, and figured maybe someone would have the answer if I opened the PR :')
