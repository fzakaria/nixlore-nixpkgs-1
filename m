From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 16:06:26 +0000
Message-ID: <413422.c3053215747@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#issuecomment-3053215747
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must agree with @ma27 here. While it is annoying how Nextcloud mixes state and config, this definitely goes beyond config. We already have a way to add apps and have them enabled automatically. I feel like anything beyond that is not really necessary, since you can just use the web interface or occ to manage the rest of the state.
