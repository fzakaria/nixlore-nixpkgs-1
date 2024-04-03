From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-desktop: use nixpkgs electron
Date: Wed, 03 Apr 2024 05:34:03 +0000
Message-ID: <300166.c2033567257@nixpkgs.nixlore.dev>
In-Reply-To: <300166@nixpkgs.nixlore.dev>
References: <300166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300166#issuecomment-2033567257
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need `systemd` anymore, but I'm not sure about `libpulseaudio`. Audio works fine for me without it, but you're the one who added it originally, so perhaps there's some setup that requires it and I'm missing it.

Discord clients often add both `libpulseaudio` and `pipewire`, but this might be because of their voice chat.

In addition, I've removed gapp wrapper since that's part of the electron wrapper.
