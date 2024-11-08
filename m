From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.119.1 -> 1.120.1
Date: Fri, 08 Nov 2024 16:41:43 +0000
Message-ID: <354083.c2465241789@nixpkgs.nixlore.dev>
In-Reply-To: <354083@nixpkgs.nixlore.dev>
References: <354083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354083#issuecomment-2465241789
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding perl back in as removed [1df8bd3](https://github.com/NixOS/nixpkgs/commit/1df8bd30472fcbf43196bc7123b9fc4b30bec83e) results in a good bulid and all working.

I instead disabled the check whether perl is on the PATH.
