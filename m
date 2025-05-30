From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: fix symlink
Date: Fri, 30 May 2025 11:38:26 +0000
Message-ID: <407382.c2922154663@nixpkgs.nixlore.dev>
In-Reply-To: <407382@nixpkgs.nixlore.dev>
References: <407382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407382#issuecomment-2922154663
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @h7x4 

Yes, I'm using this software and this module.
Sorry, I didn't express myself clearly.
what I meant is simple: before, there was a pre-start in the module with `ln -sf`, which meant it would recreate a symbolic link even if it was already present.
So have fix that with `L+` because is supported and is only for files.

Best Regards
