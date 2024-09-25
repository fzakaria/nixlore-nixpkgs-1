From: "Flo2410" <Flo2410@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Wed, 25 Sep 2024 15:12:17 +0000
Message-ID: <339059.c2374378496@nixpkgs.nixlore.dev>
In-Reply-To: <339059@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#issuecomment-2374378496
X-GitHub-Login: Flo2410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running it on x86_64-linux in an x11 wm results in a black window, it prints the following: `[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: MissingPlatformDirectoryException(Unable to get application documents directory)` I made sure `~/Documents` exists, I'll troubleshoot this later.
> 
> Apart from the update script, code lgtm.
> 
> Also 4.0.2 got released recently.

I had the same issue installing ente-auth. 
I figured out that you have to install the `xdg-user-dirs` package to fix this issue.
Unforunatly I can't rember were I read this.
