From: "anatawa12" <anatawa12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: 1.8.2 -> 1.0.1
Date: Sat, 22 Feb 2025 17:42:52 +0000
Message-ID: <368786.c2676323120@nixpkgs.nixlore.dev>
In-Reply-To: <368786@nixpkgs.nixlore.dev>
References: <368786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368786#issuecomment-2676323120
X-GitHub-Login: anatawa12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not finding unity hub is depending on how did you installed unity hub, but basically problem of ALCOM.
ALCOM have some set of hard-coded list of possible unity hub location so it might be just you've installed to location we didn't know.
Could you let us know much on ALCOM issues?

If it's from flatpak, we already have issue and awaiting flathub fix: vrc-get/vrc-get#1332
