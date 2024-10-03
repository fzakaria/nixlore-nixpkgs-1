From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: do not force wayland platform in gappsWrapperArgs
Date: Thu, 03 Oct 2024 15:40:53 +0000
Message-ID: <346189.c2391742563@nixpkgs.nixlore.dev>
In-Reply-To: <346189@nixpkgs.nixlore.dev>
References: <346189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2391742563
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also see it's xwayland because it looks like someone ran the pixels through a blur filter first :P

You should run something like `xeyes` (available as `xorg.xeyes`) then move your cursor over the window you want to check. If the eyes are moving, that window is running under X or XWayland, if the eyes are still, it's running under Wayland.
