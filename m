From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-fiddle: 0.32.6 -> 0.36.4, fix build and refactor
Date: Fri, 01 Nov 2024 15:47:53 +0000
Message-ID: <338158.c2452104427@nixpkgs.nixlore.dev>
In-Reply-To: <338158@nixpkgs.nixlore.dev>
References: <338158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338158#issuecomment-2452104427
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails
> 
> ```
> Running phase: configurePhase
> no configure script, doing nothing
> /build/source/electron-dist /build/source
> /build/source
> substitute(): ERROR: file 'node_modules/@electron/packager/dist/packager.js' does not exist
> ```

Looks like it broke because of https://github.com/NixOS/nixpkgs/pull/338093
Should be pretty easy to fix.
