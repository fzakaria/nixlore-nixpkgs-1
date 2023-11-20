From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium/electron/element-desktop on wayland fails to find libEGL.so
Date: Mon, 20 Nov 2023 13:39:26 +0000
Message-ID: <268490.c1819083399@nixpkgs.nixlore.dev>
In-Reply-To: <268490@nixpkgs.nixlore.dev>
References: <268490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268490#issuecomment-1819083399
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened #268715 to fix this issue in `chromium` directly. This way, it should be fixed for chromium itself and all electron apps running into this issue.
