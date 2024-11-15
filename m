From: "Snektron" <Snektron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.nsight_systems: fix autoPatchelf errors (and more)
Date: Fri, 15 Nov 2024 09:51:53 +0000
Message-ID: <355470.c2478398855@nixpkgs.nixlore.dev>
In-Reply-To: <355470@nixpkgs.nixlore.dev>
References: <355470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355470#issuecomment-2478398855
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like those are 2 separate errors, btw. Adding xmessage to my environment shows a popup with the Qt platform plugin error from above. On a side note, im using Wayland, but neither QT_QPA_PLATFORM=wayland nor QT_QPA_PLATFORM=xcb seem to work.
