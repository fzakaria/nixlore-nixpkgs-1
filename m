From: "Amanse" <Amanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] winePackages.{stable,unstable,staging}: * -> 9.0; winetricks: 20230212 -> 20240105
Date: Fri, 19 Jan 2024 18:45:27 +0000
Message-ID: <281905.c1900927231@nixpkgs.nixlore.dev>
In-Reply-To: <281905@nixpkgs.nixlore.dev>
References: <281905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1900927231
X-GitHub-Login: Amanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which here are added only if the supportFlag waylandSupport is true.

ah yes, that makes sense, but it does compile without adding any extra dependency, i only changed source and it worked, did not check if wayland was working on the result, probably should check that

> (Thinking about it, is there any point on still having wine-wayland?)

not really, will it even be updated now?
