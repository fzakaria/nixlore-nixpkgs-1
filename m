From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Fri, 14 Mar 2025 15:26:22 +0000
Message-ID: <388067.c2725029970@nixpkgs.nixlore.dev>
In-Reply-To: <388067@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#issuecomment-2725029970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 , I made a patch that makes a patch that puts makes it use the right paths: [beardhatcode@3d0d447](https://github.com/beardhatcode/nixpkgs/commit/3d0d4473ae83b0bbc68df5b1813849ebc4b34b83)

I don't really want to do this. Changing the defaults behind the back silently and throwing errors when any of those settings are set can certainly brick your nextcloud mid upgrade, especially in the future with maybe new migrations. 7.5.0 already bricked your nextcloud mid upgrade and required a hotfix to recover.
