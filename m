From: "alexpyattaev" <alexpyattaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: betterbird graphic bug
Date: Wed, 31 Jan 2024 14:58:46 +0000
Message-ID: <273848.c1919276739@nixpkgs.nixlore.dev>
In-Reply-To: <273848@nixpkgs.nixlore.dev>
References: <273848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273848#issuecomment-1919276739
X-GitHub-Login: alexpyattaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite certain wayland is off, I am using plasma desktop. 
Error persists with the flag set.

MOZ_ENABLE_WAYLAND=0 betterbird
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: vaapitest: ERROR (t=0.500193) [GFX1-]: vaapitest: ERROR
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: vaapitest: ERROR (t=0.500193) |[1][GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.
 (t=0.500223) [GFX1-]: vaapitest: VA-API test failed: failed to initialise VAAPI connection.
