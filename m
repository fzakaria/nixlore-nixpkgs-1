From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freerdp: drop freerdp 2.x, move to by-name
Date: Thu, 17 Jul 2025 09:58:59 +0000
Message-ID: <392754.c3083428627@nixpkgs.nixlore.dev>
In-Reply-To: <392754@nixpkgs.nixlore.dev>
References: <392754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392754#issuecomment-3083428627
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't reported this exact bug upstream yet.
Looking further into available options with freerdp3, it seems to me that for usage with Wayland sdl-freerdp binary is recommended.
However, according to https://github.com/FreeRDP/FreeRDP/issues/9399#issuecomment-1723630867 clipboard support is only available with SDL3. Nixpkgs package still uses SDL2 and I checked that clipboard share indeed doesn't work.
I think I'll try to build our package with SDL3 and see if it works.
