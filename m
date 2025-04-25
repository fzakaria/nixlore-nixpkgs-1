From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apksigner: 34.0.5-unstable-2024-03-06 -> 35.0.6-unstable-2024-11-15
Date: Fri, 25 Apr 2025 10:42:18 +0000
Message-ID: <401142.c2830061285@nixpkgs.nixlore.dev>
In-Reply-To: <401142@nixpkgs.nixlore.dev>
References: <401142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401142#issuecomment-2830061285
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems apksigner always report 0.9
> 
> This would be an issue, as hooks like `versionCheckHook` won't work with this.

At least Debian used to specify version 0.8, but changed to the other version scheme after some time: https://repology.org/project/apksigner/versions
