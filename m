From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add package simplex-chat
Date: Tue, 12 Dec 2023 14:17:04 +0000
Message-ID: <273238.c1852124009@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238#issuecomment-1852124009
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Yup, thanks! I hadn't refreshed and didn't see your comment while writing my last comment -- am currently reading up on the import-from-derivation topic. Also, the hint to look at `non-hackage-packages.nix` is also very useful! There was an existing package [simplex-chat-desktop package](https://github.com/NixOS/nixpkgs/blob/776664d0cf3903a79e379985e86e65620c781a6d/pkgs/by-name/si/simplex-chat-desktop/package.nix), so I just added mine next to it.. But `non-hackage-packages.nix` looks like a much better destination.
