From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 12 Sep 2024 16:27:46 +0000
Message-ID: <331150.c2346748844@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2346748844
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the desktop entry written in `postInstall` to `$out/share` isn't being used?
> 
> That one should be using `NexusMods.App` from the PATH, rather than using an absolute file path. If the desktop entry is pointing to the unwrapped exe in `$out/lib`, then it must be coming from somewhere else...

I believe this might be for the other desktop entries that make up the file associations. Those are the only ones written at runtime from what I remember.
