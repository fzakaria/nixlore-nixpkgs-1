From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Thu, 13 Mar 2025 16:27:26 +0000
Message-ID: <389363.c2721889227@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2721889227
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that clj did not want to respect the home directory I specified using `$HOME`. (It was probably just using ~nixbld1 or something to get the home directory, which is `$NIX_BUILD_TOP` usually `/build` on linux.

In normal circumstances, it should be `/build` but it seems like it tried `/var/empty` using nixpkgs-review....
Don't know why...
What would be ideal is if we could force clj to put the cache in a specific directory.
I'll look into it.
