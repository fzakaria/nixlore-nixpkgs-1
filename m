From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.radish-bdd: fix missing yaml dependency
Date: Sat, 09 Nov 2024 16:13:38 +0000
Message-ID: <353167.c2466271854@nixpkgs.nixlore.dev>
In-Reply-To: <353167@nixpkgs.nixlore.dev>
References: <353167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353167#issuecomment-2466271854
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/radish-bdd/radish/blob/v0.17.1/requirements.txt shows even more changes are required.

Missing is `ipython` which is only used for an obscure debugging functionality. (so i would opt for not adding it as the size to usefullnes is not worth it)

For `coverage` i don't know since no one was using this extension until now it might be fine to also not include it by default.
