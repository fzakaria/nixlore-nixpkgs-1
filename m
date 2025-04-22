From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: add support for PCL
Date: Tue, 22 Apr 2025 07:16:45 +0000
Message-ID: <398393.c2820330713@nixpkgs.nixlore.dev>
In-Reply-To: <398393@nixpkgs.nixlore.dev>
References: <398393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398393#issuecomment-2820330713
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great stuff but I'm not sure it should be merged as-is, I think it would be preferable to keep 1.0.0 available. Ideally this PR would be exposed as another package such as `freecad-with-PCL` (or something along those lines) with a package override option to build `withPCL` support being exposed on the main package. 

@srounce Sure, yeah. I'm not trying to bump the version or get this merged, now. It's in draft. Whenever FreeCAD bumps a new release we can refactor a bit and add a new package.

But, why not add libpcl by default? I didn't compare binary sizes but I wouldn't expect it to be a big cost by any measurement.
