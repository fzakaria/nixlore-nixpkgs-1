From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: more Bazel versions
Date: Thu, 24 Oct 2024 03:56:46 +0000
Message-ID: <339241.c2434199572@nixpkgs.nixlore.dev>
In-Reply-To: <339241@nixpkgs.nixlore.dev>
References: <339241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339241#issuecomment-2434199572
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yeah I don't think we can support more than one version per major version at the time. You can always look for the specific version you want in one of the package search engines, like https://www.nixhub.io/packages/bazel. There's no guarantee you'll find the exact version you want, but you might find one that is close enough that patching either your project or the bazel derivation to work how you want is easier at least.
