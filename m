From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6: 6.6.3 -> 6.7.0
Date: Wed, 17 Apr 2024 14:03:29 +0000
Message-ID: <300933.c2061342489@nixpkgs.nixlore.dev>
In-Reply-To: <300933@nixpkgs.nixlore.dev>
References: <300933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300933#issuecomment-2061342489
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This same issue is also reported by some Arch Linux users. Appears that all windows that's created maximized under gnome wayland are not visible. A temporary workaround is to set `QT_QPA_PLATFORM=xcb` to force the use of x11.
