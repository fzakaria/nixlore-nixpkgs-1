From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 25 Apr 2025 15:31:48 +0000
Message-ID: <401446.r2794507407@nixpkgs.nixlore.dev>
In-Reply-To: <401446@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#pullrequestreview-2794507407
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package builds on `x86_64-linux` and `aarch64-linux`. The binaries can be run.

The outputs look okay, but I wonder whether it would make sense to split them, to separate the binary from the development files. I know too little about how OpenSTA is typically used to make a recommendation.

The licence information fits the upstream repository and the update script works fine.

Reviewed-by: illdefined <illdefined@users.noreply.github.com>
