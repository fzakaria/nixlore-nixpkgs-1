From: "robotfishe" <robotfishe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Wed, 11 Jun 2025 18:51:38 +0000
Message-ID: <345590.c2963842366@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-2963842366
X-GitHub-Login: robotfishe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One step closer to a solution:

I was able to get OrcaSlicer to launch in a working state on Wayland with an Nvidia GPU by setting `GBM_BACKEND=dri` in the desktop entry. However, the only way I could figure out to set that variable for every instance of OrcaSlicer no matter how it's launched was an overlay - and building that overlay crashed my machine twice before I gave up.
