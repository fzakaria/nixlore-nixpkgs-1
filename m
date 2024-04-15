From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron: Add libnotify, pipewire, and several other runtime dependencies to RPATH; fixes desktop notifications and screenshare
Date: Mon, 15 Apr 2024 22:16:50 +0000
Message-ID: <303590.c2057904715@nixpkgs.nixlore.dev>
In-Reply-To: <303590@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590#issuecomment-2057904715
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Non exhaustive list of package I found from the root of this repo with this command:
> […] 

thanks, that's a good starting point.

> Would this `rpath` fix only work for packages using nixpkgs source-built `electron` or also with packages that ship with it's own bundled `electron` version, like `signal-desktop`?

I don't see a reason why it wouldn't also work with bundled `electron` versions, but of course those would need to have their own `patchelf` invocations.
