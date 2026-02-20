From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_7: aarch64-darwin build broken with enableNixHacks, necessary for buildBazelPackage
Date: Fri, 20 Feb 2026 22:56:49 +0000
Message-ID: <390395.c3937540069@nixpkgs.nixlore.dev>
In-Reply-To: <390395@nixpkgs.nixlore.dev>
References: <390395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390395#issuecomment-3937540069
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should consider adding `bazelWithNixHacks` to the top level package set, analogous to `jaxWithCuda`. Hopefully that will help flag these failures in the future. Presumably this should've been caught by all the failing `buildBazelPackage` calls, but I guess someone looked past that.
