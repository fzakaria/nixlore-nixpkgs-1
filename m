From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Mon, 19 May 2025 16:40:23 +0000
Message-ID: <392737.c2891648813@nixpkgs.nixlore.dev>
In-Reply-To: <392737@nixpkgs.nixlore.dev>
References: <392737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737#issuecomment-2891648813
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 25.02.5, and updated the description.

I do get graphics issues with 25.02.5, i.e. I need to use software rendering as documented [here](https://docs.ankiweb.net/platform/linux/display-issues.html). I'm on the amdgpu driver (an RX 6700 XT) under wayland.

I'm kinda curious if other people get this too with this update, since if it's everyone we should probably dig deeper... and if it's just me, ah well, it's not like software rendering is too slow for me :sweat_smile:
