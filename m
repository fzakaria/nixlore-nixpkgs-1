From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: use buildDotnetModule
Date: Wed, 11 Jun 2025 20:39:34 +0000
Message-ID: <413997.c2964087064@nixpkgs.nixlore.dev>
In-Reply-To: <413997@nixpkgs.nixlore.dev>
References: <413997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413997#issuecomment-2964087064
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong, the build works fine with `buildDotnetModule`. Maybe we should just keep the upstream unstable build, since 1.15.3 looks a bit outdated? In the master branch, we could update `dotnet` and remove `cctask`.
