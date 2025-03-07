From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: elaborate Go toolchain environment
Date: Fri, 07 Mar 2025 04:42:38 +0000
Message-ID: <386611.c2705516153@nixpkgs.nixlore.dev>
In-Reply-To: <386611@nixpkgs.nixlore.dev>
References: <386611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386611#issuecomment-2705516153
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> go: clean up GOOS/GOARCH/etc
> This is a minor clean up that changes the existing implementation to use {build,host,target}Platform’s go attribute without mass rebuilds.

I'd prefer a more complete cleanup even if it is a mass rebuild. If you'd prefer to keep this PR small we could do just the lib/systems changes in this PR on master and the go cleanup in another PR on staging.
