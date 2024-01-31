From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: betterbird graphic bug
Date: Wed, 31 Jan 2024 14:57:24 +0000
Message-ID: <273848.c1919274018@nixpkgs.nixlore.dev>
In-Reply-To: <273848@nixpkgs.nixlore.dev>
References: <273848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273848#issuecomment-1919274018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try starting it with MOZ_ENABLE_WAYLAND=0 env set regardless? If you are using gnome, you are on wayland.
