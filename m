From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Tue, 15 Apr 2025 15:58:09 +0000
Message-ID: <397036.c2806583959@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2806583959
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of this writing, the current Zoom release for Linux is still "6.4.3 (827)", which [I cannot make work properly](https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2782940887) without `buildFHSEnv`.

So I hereby declare this pull request ready to be reviewed and eventually merged, on which we will have a usable and up-to-date Zoom client in NixOS 25.05.

Note: Besides the tests documented in the PR text, I also quickly tested after merging the branch with the [upcoming `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/52fa4abe16158f085e3cdf79ce2cbd6fa25bf076) that includes the [latest `staging-next`](https://github.com/NixOS/nixpkgs/pull/395862): It seems to work without further problems.
