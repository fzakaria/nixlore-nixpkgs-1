From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL driver failure on unstable after update
Date: Mon, 26 Feb 2024 00:29:34 +0000
Message-ID: <281009.c1963124253@nixpkgs.nixlore.dev>
In-Reply-To: <281009@nixpkgs.nixlore.dev>
References: <281009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281009#issuecomment-1963124253
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, OpenGl appears to work for Wayland applications, and I only notice that `swrend`/LLVMPIPE is chosen for Xwayland. Some applications tell me that they failed to load Zink, but the driver is present at `/run/opengl-driver/lib/dri/zink_dri.so`.
