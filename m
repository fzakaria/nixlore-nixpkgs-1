From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify support for jdk23 on darwin/aarch64
Date: Tue, 04 Mar 2025 08:24:09 +0000
Message-ID: <377908.c2696604287@nixpkgs.nixlore.dev>
In-Reply-To: <377908@nixpkgs.nixlore.dev>
References: <377908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377908#issuecomment-2696604287
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package search currently lists the platforms incorrectly, since we use a different default JDK for Linux / Darwin (OpenJDK, Zulu). Since the platform list is evaluated on Linux it only considers the OpenJDK package.

I think this was reported a while ago in https://github.com/NixOS/nixos-search/, but I can't find the issue now.
