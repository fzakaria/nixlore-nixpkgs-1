From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] mesa: fix for darwin
Date: Thu, 22 Feb 2024 01:15:23 +0000
Message-ID: <290525.c1958485688@nixpkgs.nixlore.dev>
In-Reply-To: <290525@nixpkgs.nixlore.dev>
References: <290525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290525#issuecomment-1958485688
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing a weird error
```
../src/glx/apple/apple_glx.h:38:10: fatal error: 'Xplugin.h' file not found                                                                     
#include <Xplugin.h>                                                                                                                            
         ^~~~~~~~~~~    
```
despite `darwin.apple_sdk.libs.Xplugin` being in the propagatedBuildInputs.
