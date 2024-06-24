From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland QT_QPA_PLATFORM variable format appears to incorrectly use commas instead of semicolons
Date: Mon, 24 Jun 2024 11:35:15 +0000
Message-ID: <322153.c2186365913@nixpkgs.nixlore.dev>
In-Reply-To: <322153@nixpkgs.nixlore.dev>
References: <322153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322153#issuecomment-2186365913
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this by just setting an environment variable in Hyprland's config. Since I have a suspicion that this might have been a PEBKAC, I'll close the issue for now.
