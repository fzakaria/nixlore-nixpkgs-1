From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Sat, 24 May 2025 15:22:18 +0000
Message-ID: <392737.r2866363790@nixpkgs.nixlore.dev>
In-Reply-To: <392737@nixpkgs.nixlore.dev>
References: <392737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737#pullrequestreview-2866363790
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested it and everything looks good

> I'm kinda curious if other people get this too with this update, since if it's everyone we should probably dig deeper... and if it's just me, ah well, it's not like software rendering is too slow for me 😅

I have an AMD APU and Vulkan rendering doesn't work for me (don't think it ever did), but OpenGL does. I also have an Nvidia GPU and everything works with it, so this could likely be an AMD-related issue (or Wayland, or both?). That said, I usually use software rendering too because it seems smoother to me.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
