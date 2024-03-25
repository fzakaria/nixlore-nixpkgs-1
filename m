From: "SullivanNagler" <SullivanNagler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: betterbird graphic bug
Date: Mon, 25 Mar 2024 12:26:37 +0000
Message-ID: <273848.c2017890556@nixpkgs.nixlore.dev>
In-Reply-To: <273848@nixpkgs.nixlore.dev>
References: <273848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273848#issuecomment-2017890556
X-GitHub-Login: SullivanNagler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, almost same problem on nixos 23.11 and ustable with this same absence of mail showing up inline and in a new window and this error on the lauch of betterbird in the terminal :
```
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: vaapitest: ERROR (t=0.887086) [GFX1-]: vaapitest: ERROR
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: vaapitest: ERROR (t=0.887086) |[1][GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.
 (t=0.887115) [GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.

Gdk-Message: 13:25:13.597: Unable to load hand2 from the cursor theme
Gdk-Message: 13:25:17.115: Unable to load sb_v_double_arrow from the cursor theme
```
thx
