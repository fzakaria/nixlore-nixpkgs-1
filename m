From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Thu, 18 Jan 2024 08:49:03 +0000
Message-ID: <275947.c1898043601@nixpkgs.nixlore.dev>
In-Reply-To: <275947@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#issuecomment-1898043601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge you self-merged this PR without any approvals.

I don't think you should have done so for the changes to cc-wrapper, especially with junk like `TODO: TODO:` and `The above "fix" may be incorrect` in your PR.

`cc-wrapper` is a high-traffic area, and it's a lot of work to keep it from becoming more of a mess than it already is.  This PR has made that task even harder.
