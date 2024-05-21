From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamPackages.steamcmd: add mainProgram, fix fetch url to use an archive
Date: Tue, 21 May 2024 14:18:11 +0000
Message-ID: <312753.r2068772170@nixpkgs.nixlore.dev>
In-Reply-To: <312753@nixpkgs.nixlore.dev>
References: <312753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312753#pullrequestreview-2068772170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src should be fetched via web.archive.org otherwise we might get a wrong hash when they ever update it.

Also we can switch to hash while we are at it.

https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz
