From: "matonline15" <matonline15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: doesn't work with prism
Date: Sun, 24 May 2026 05:04:51 +0000
Message-ID: <395288.c4527458257@nixpkgs.nixlore.dev>
In-Reply-To: <395288@nixpkgs.nixlore.dev>
References: <395288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395288#issuecomment-4527458257
X-GitHub-Login: matonline15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add `/run/opengl-driver/lib` to your `LD_LIBRARY_PATH`

Here's my 'Wrapper' command: `/run/wrappers/bin/gamescope --force-grab-cursor --prefer-vk-device=1002:15dd -W 1280 -H 720 -r 90 -- env DRI_PRIME=1002:67ef! LD_LIBRARY_PATH="/run/opengl-driver/lib:$LD_LIBRARY_PATH"`

and in Tweaks tab, enable 'Use system installation of GLFW'
