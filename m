From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.jaxlib: use `targetPrefix` pattern
Date: Sat, 17 Feb 2024 13:44:56 +0000
Message-ID: <289427.c1950196740@nixpkgs.nixlore.dev>
In-Reply-To: <289427@nixpkgs.nixlore.dev>
References: <289427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289427#issuecomment-1950196740
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the symlinkJoin is going to have to stay, because bazel hardcodes `${prefix}/bin/ar` etc
