From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djlint: 1.32.1 -> 1.34.1
Date: Thu, 18 Jan 2024 09:43:37 +0000
Message-ID: <277309.c1898131862@nixpkgs.nixlore.dev>
In-Reply-To: <277309@nixpkgs.nixlore.dev>
References: <277309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277309#issuecomment-1898131862
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken after the update, nixos has `pathspec` version 0.11 and djlint now wants version at least 0.12
