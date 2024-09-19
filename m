From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 19 Sep 2024 08:22:31 +0000
Message-ID: <327982.c2360315189@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2360315189
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can already run Zen on NixOS with this flake https://github.com/MarceColl/zen-browser-flake. It runs and patches the binary release. Initially I tried packaging it with the appimage with wrapType2 but it had serious performance issues for me, borderline unusable.
