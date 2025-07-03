From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable Virtualbox guest modules
Date: Thu, 03 Jul 2025 16:24:54 +0000
Message-ID: <421925.c3032862604@nixpkgs.nixlore.dev>
In-Reply-To: <421925@nixpkgs.nixlore.dev>
References: <421925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421925#issuecomment-3032862604
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please take a look at the comments right above the lines you changed.
> 
> This also needs release notes, potential module system updates, and a path forward for people still using the non-mainline Kernel modules (or explicitly drop, if all features did land).

Sure. For now this is just a base to work on and to discuss. A proper commit message and PR description are missing as well.

What could be a solution for the non-mainline modules if dropping is not an option? Renaming them? That would allow enabling the mainline kernel modules in any case and disabling them when needed.
