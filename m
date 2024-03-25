From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: 29.2 -> 29.3
Date: Mon, 25 Mar 2024 10:43:32 +0000
Message-ID: <298664.c2017705623@nixpkgs.nixlore.dev>
In-Reply-To: <298664@nixpkgs.nixlore.dev>
References: <298664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298664#issuecomment-2017705623
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can, please try to patch emacs28. Perhaps other distros have created such a patch already.  
Is it even vulnerable though?

If that's too much work, I'd mark emacs28 as insecure. It's then up to the user to either opt to use emacs29 or allow the insecure emacs28.
