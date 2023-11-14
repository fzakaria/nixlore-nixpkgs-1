From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: LWJGL fails to locate libGL.so
Date: Tue, 14 Nov 2023 20:36:36 +0000
Message-ID: <267463.c1811227207@nixpkgs.nixlore.dev>
In-Reply-To: <267463@nixpkgs.nixlore.dev>
References: <267463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267463#issuecomment-1811227207
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although since the older version of prismlauncher works, I'm not sure whether the specific driver in use matters, right

I don't really think the latest version of Prism Launcher would cause this out of the blue. It could be some driver issue.

Could you confirm that the java binary used by the game is a *good* one by auto-detecting it in the settings again? Note that the Java binary path will be outdated, every time there is a major rebuild of Nixpkgs that'd cause java to rebuild.
