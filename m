From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack segfaults during startup after upgrading (4.37.101 -> 4.38.121)
Date: Thu, 06 Jun 2024 10:47:59 +0000
Message-ID: <317708.c2151983463@nixpkgs.nixlore.dev>
In-Reply-To: <317708@nixpkgs.nixlore.dev>
References: <317708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317708#issuecomment-2151983463
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this also happens for me when using the original bump from #312017 (github:NixOS/nixpkgs/68fc12548b69#slack), whereas the current nixos-24.05 version works (github:NixOS/nixpkgs/0b8e7a1ae5a9#slack). Maybe some other fix needs to be backported as well?
