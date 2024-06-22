From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Sat, 22 Jun 2024 08:14:09 +0000
Message-ID: <321076.c2183912335@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2183912335
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to add `extraPackages` or `optionalDeps` to the yazi module or should the package just be overwritten?

Also, are these changes considered a breaking API change and thus can't be backported to the stable branch?
