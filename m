From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_20 fails to install some native npm packages on darwin
Date: Thu, 11 Jul 2024 23:59:04 +0000
Message-ID: <326173.c2224136302@nixpkgs.nixlore.dev>
In-Reply-To: <326173@nixpkgs.nixlore.dev>
References: <326173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326173#issuecomment-2224136302
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got the error today, I think it's related to xcode dev tools and not sandboxed on darwin. I would assume we just need to properly provide those binaries in the derivation...

https://github.com/user-attachments/assets/30bdfd34-892b-45e2-a664-ffe9ea9befa4
