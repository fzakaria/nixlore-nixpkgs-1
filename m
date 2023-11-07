From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devmode: migrate into pkgs/by-name
Date: Tue, 07 Nov 2023 16:01:39 +0000
Message-ID: <265259.c1799028711@nixpkgs.nixlore.dev>
In-Reply-To: <265259@nixpkgs.nixlore.dev>
References: <265259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265259#issuecomment-1799028711
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd agree with @mightyiam here, let's not expose this in `pkgs` unless we're certain of its interface. Instead third-party users can still `callPackage` the path to the package directly (which might break in the future as we should be expecting, generally paths are not a stable interface).
