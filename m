From: "KamWithK" <KamWithK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: add credentials file option
Date: Sun, 02 Feb 2025 05:49:13 +0000
Message-ID: <356919.c2629255171@nixpkgs.nixlore.dev>
In-Reply-To: <356919@nixpkgs.nixlore.dev>
References: <356919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356919#issuecomment-2629255171
X-GitHub-Login: KamWithK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would rather store the generated file in the runtime directory. That way it does not exist outside of the lifecycle of the service.
> 
> This is my proposed change: [squalus@e661525](https://github.com/squalus/nixpkgs/commit/e661525126c681276009874a223810b4ed1f221f)

I have made the change to store the generated file in the runtime directory but it's a bit different to how you did it because when I tried to test out your changes and cat the settings file it wasn't the merged version
