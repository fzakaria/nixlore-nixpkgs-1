From: "spacebanana420" <spacebanana420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scala-cli fails to build projects when using the --jvm argument
Date: Sat, 10 Feb 2024 14:16:42 +0000
Message-ID: <287268.c1937018108@nixpkgs.nixlore.dev>
In-Reply-To: <287268@nixpkgs.nixlore.dev>
References: <287268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287268#issuecomment-1937018108
X-GitHub-Login: spacebanana420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of scala-cli in my NixOS unstable VM gives more information. The issue is that it's using JVM binaries dynamically linked to paths that do not exist on NixOS.

![Screenshot_20240210_141100](https://github.com/NixOS/nixpkgs/assets/98528301/6ebca3c0-3708-49a8-803c-f88c4c0dd6b2)

I ran the same command with ```steam-run``` to emulate traditional Linux bin and lib paths and it worked.
This method also worked on my NixOS stable host.
