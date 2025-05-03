From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Sat, 03 May 2025 18:17:56 +0000
Message-ID: <397036.c2848744597@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2848744597
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m talking about the [official Zoom macOS app](https://zoom.us/client/6.4.6.53970/zoomusInstallerFull.pkg?archType=arm64&ampDeviceId=556b8148-2ffd-4eac-a691-c88e8e099094&ampSessionId=1746296149400&ampDeviceId=556b8148-2ffd-4eac-a691-c88e8e099094&ampSessionId=1746296149400&ampDeviceId=556b8148-2ffd-4eac-a691-c88e8e099094&ampSessionId=1746296149400), @booxter. 

If someone would like to package Zoom for Darwin again in nixpkgs, it’ll be a completely separate derivation than the one that now exists, since we need to do Linux specific things to get it running.
