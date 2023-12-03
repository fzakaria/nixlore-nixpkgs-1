From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create outputsToInstall outputs in main derivation
Date: Sun, 03 Dec 2023 01:19:28 +0000
Message-ID: <270232.c1837300719@nixpkgs.nixlore.dev>
In-Reply-To: <270232@nixpkgs.nixlore.dev>
References: <270232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270232#issuecomment-1837300719
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand these hacks. Why do we need to provide outputsToInstall if we then set `outputs = pkgList.outputsToInstall`?
