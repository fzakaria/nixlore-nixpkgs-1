From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dockerTools: fix includeStorePaths when enableFakechroot
Date: Wed, 17 Jan 2024 12:52:59 +0000
Message-ID: <271976.c1895751321@nixpkgs.nixlore.dev>
In-Reply-To: <271976@nixpkgs.nixlore.dev>
References: <271976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271976#issuecomment-1895751321
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added added a few test cases so that the `includeStorePaths` tests exercise both code paths.
This can be merged when ofborg agrees.

@ofborg test docker-tools
