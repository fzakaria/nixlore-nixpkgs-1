From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Greeter crashes in some combination used with kwin
Date: Fri, 16 Aug 2024 08:39:03 +0000
Message-ID: <311450.c2293087627@nixpkgs.nixlore.dev>
In-Reply-To: <311450@nixpkgs.nixlore.dev>
References: <311450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311450#issuecomment-2293087627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are frankly having to many issues about plasma and some kind of Nvidia thing often related to prime and I lost track. My Nvidia box and Intel laptop with plasma 6 and Wayland only works and I can't reproduce this.

If you get a console with only a cursor this means your graphics stack is broken. In my experience this is usually because some graphic rendering related variables are changed to force a rendering technique, a GPU or icd file and the application doesn't support that specific thing. Remove all of those and then things should work.

Also most of those issues are probably upstream issues and are not actionable for the plasma maintainers.
