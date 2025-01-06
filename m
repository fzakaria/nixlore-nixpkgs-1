From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2024.1224.1 -> 2025.101.0
Date: Mon, 06 Jan 2025 08:40:14 +0000
Message-ID: <369925.c2572575428@nixpkgs.nixlore.dev>
In-Reply-To: <369925@nixpkgs.nixlore.dev>
References: <369925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369925#issuecomment-2572575428
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apologies, looks to be an nvidia config issue. Seems like `eglinfo` also returns the same error with `libEGL warning: egl: failed to create dri2 screen`, I'll have to look into this in my own time haha.

###### (I originally assumed it was an issue with this package seeing as I don't see that error on games through steam and other native linux games.)
