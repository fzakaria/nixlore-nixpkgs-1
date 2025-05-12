From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Mon, 12 May 2025 05:45:37 +0000
Message-ID: <401159.c2870912568@nixpkgs.nixlore.dev>
In-Reply-To: <401159@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#issuecomment-2870912568
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing I noticed is that the tests run successfully when the `cosmic-workspaces-epoch` package commented out in the module. Not sure why that happens but it _is_ a core package so keeping the patches as-is. Ready for review.
> 
> I think this is because `cosmic-workspaces-epoch` is just the tool to manipulate or edit current workspaces like pining and change order and not the workspaces it self.

Which is why it surprised me. It is clearly a core part of the desktop environment.

> 
> IMHO It should be an optional dependency.

I don't understand the reasoning behind this. Do you mind clarifying?
