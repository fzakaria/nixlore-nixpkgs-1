From: "wwmoraes" <wwmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goutline: init at 1.0.1
Date: Tue, 20 Aug 2024 15:54:48 +0000
Message-ID: <334258.c2299194018@nixpkgs.nixlore.dev>
In-Reply-To: <334258@nixpkgs.nixlore.dev>
References: <334258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334258#issuecomment-2299194018
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upon closer look, I may have another couple of suggestions regarding the packaging, but before I mention those: Have you considered whether this package is used broadly enough to warrant maintaining it in Nixpkgs (per the informal criteria found [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package))? If not, there's always the NUR as mentioned in that same section of the documentation. My question comes from the last commit to the project occurring 4 years ago and the GitHub repository not seeing any stars -- neither of which means the project should not be a part of Nixpkgs, but both of which may indicate an unmaintained and/or niche project that not many users will seek out.

That's a fair question. I presume the CLI isn't popular as it is installed from source by its companion [Visual Studio Code extension](https://marketplace.visualstudio.com/items?itemName=1pkg.gopium) if its not on the PATH. The extension documentation mentions that.

Commit-wise its expected: the Golang programming language didn't introduce any breaking changes to its tagging syntax, so this tool has no need to update often. Excuses apart, I have to agree that it looks niche. I'm fine with keeping it in a NUR, as I already [have a repository I use as testbed](https://github.com/wwmoraes/kaizen/blob/master/default.nix) to avoid development noise here.
