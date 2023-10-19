From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Thu, 19 Oct 2023 22:11:20 +0000
Message-ID: <261745.r1688743520@nixpkgs.nixlore.dev>
In-Reply-To: <261745@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#pullrequestreview-1688743520
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just a few remaining nits. I'm not very well versed at dotnet stuff, but it builds and it looks like it's running okay (once I set `DOWNLOAD_PATH` at least)

Result of `nixpkgs-review pr 261745` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- torrentstream

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
