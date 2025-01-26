From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications (gnome related possibly) don't work after update
Date: Sun, 26 Jan 2025 10:47:09 +0000
Message-ID: <353990.c2614321644@nixpkgs.nixlore.dev>
In-Reply-To: <353990@nixpkgs.nixlore.dev>
References: <353990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353990#issuecomment-2614321644
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AMD GPU same issue with `GDK_BACKEND=wayland`. `GDK_BACKEND=x11` works fine.
Just checked on latest release.

`"GDK_DISABLE" = "gles-api";` made no effect, but `GSK_RENDERER=cairo` works with GDK_BACKEND=wayland.
