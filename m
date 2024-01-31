From: "alexpyattaev" <alexpyattaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: betterbird graphic bug
Date: Wed, 31 Jan 2024 15:25:53 +0000
Message-ID: <273848.c1919334254@nixpkgs.nixlore.dev>
In-Reply-To: <273848@nixpkgs.nixlore.dev>
References: <273848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273848#issuecomment-1919334254
X-GitHub-Login: alexpyattaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, just switched to wayland, nothing seems to be obviously broken, except for betterbird. Now it has more errors though:

$ betterbird 
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: vaapitest: ERROR (t=0.548098) [GFX1-]: vaapitest: ERROR
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: vaapitest: ERROR (t=0.548098) |[1][GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.
 (t=0.548116) [GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.
Gdk-Message: 17:23:18.778: Unable to load sb_h_double_arrow from the cursor theme
Gdk-Message: 17:23:20.522: Unable to load sb_v_double_arrow from the cursor theme


Confirmed via xeyes that betterbird is indeed running under wayland.
