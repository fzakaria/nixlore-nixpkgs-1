From: "KodyVB" <KodyVB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: betterbird graphic bug
Date: Sat, 16 Dec 2023 01:14:09 +0000
Message-ID: <273848.c1858657049@nixpkgs.nixlore.dev>
In-Reply-To: <273848@nixpkgs.nixlore.dev>
References: <273848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273848#issuecomment-1858657049
X-GitHub-Login: KodyVB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been experiencing the same problem, and when I open Betterbird I get the following in the terminal:

```sh
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: vaapitest: ERROR (t=0.770403) [GFX1-]: vaapitest: ERROR
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: vaapitest: ERROR (t=0.770403) |[1][GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.
 (t=0.770436) [GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.
```

I'm using version 115.4.2-bb17 from 23.11
