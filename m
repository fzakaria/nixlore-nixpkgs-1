From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Thu, 16 Oct 2025 20:20:38 +0000
Message-ID: <383728.c3412704144@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-3412704144
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2¢ would be that I don't feel that strongly against the wrapper approach anymore, especially since it turns out that we never got around to add `XDG_CONFIG_DIRS` support. I do think let's maybe try again in another PR to try to distance ourselves from a lot of the bickering present above.
