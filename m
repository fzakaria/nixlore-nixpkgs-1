From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Wed, 12 Mar 2025 05:56:45 +0000
Message-ID: <367406.c2716607132@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#issuecomment-2716607132
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, in order to move forward, I've changed my strategy. I'll focus here to change the default version and mark openexr v2 as insecure, without necessarily fixing all the packages. The rest can wait other merge requests.

Please if you're going to switch major versions of a library, test to make sure it actually works. Someone tried to do this several months ago, and a bunch of stuff didn't work. 

Seems better to mark v2 as broken, let the apps break, and let the maintainer fix it.
