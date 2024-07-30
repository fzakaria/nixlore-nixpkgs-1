From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbeaver-bin fails to start in master branch
Date: Tue, 30 Jul 2024 00:14:30 +0000
Message-ID: <330889.c2257228802@nixpkgs.nixlore.dev>
In-Reply-To: <330889@nixpkgs.nixlore.dev>
References: <330889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330889#issuecomment-2257228802
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this. I'm guessing something is wrong with how we pass the java installation to dbeaver. Seems like https://github.com/NixOS/nixpkgs/pull/312374/commits/f467be8e15f8905e2e9d117eb2b21978a6c90e0c fixed a similar issue.

Can you try going into a nix shell with `swt` package and launch dbeaver?
