From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt does not start: ModuleNotFoundError: No module named 'openshot'
Date: Sun, 13 Oct 2024 10:23:35 +0000
Message-ID: <345314.c2408919444@nixpkgs.nixlore.dev>
In-Reply-To: <345314@nixpkgs.nixlore.dev>
References: <345314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345314#issuecomment-2408919444
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started bisecting it but ran into a staging merge.
Known good commit: fa4b81d8e9ad1f7b35c9f2cdb41318e3487eaf9a
Known bad commit: 149a15141ad00c1b525ac02dacdb526b62c53e50
Diff: https://github.com/nixos/nixpkgs/compare/fa4b81d8e9ad1f7b35c9f2cdb41318e3487eaf9a...149a15141ad00c1b525ac02dacdb526b62c53e50

cc @AndersonTorres as the package maintainer
