From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Sat, 10 May 2025 06:48:51 +0000
Message-ID: <401159.c2868536528@nixpkgs.nixlore.dev>
In-Reply-To: <401159@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#issuecomment-2868536528
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I noticed is that the tests run successfully when the `cosmic-workspaces-epoch` package commented out in the module. Not sure why that happens but it _is_ a core package so keeping the patches as-is. Ready for review.

I think this is because `cosmic-workspaces-epoch` is just the tool to manipulate or edit current workspaces like pining and change order and not the workspaces it self.

IMHO It should be an optional dependency.
