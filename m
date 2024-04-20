From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Sat, 20 Apr 2024 13:48:53 +0000
Message-ID: <302442.c2067680281@nixpkgs.nixlore.dev>
In-Reply-To: <302442@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#issuecomment-2067680281
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I relaxed the dependency for `nvim-nio` but it still fails to find other deps:
> 
> ```
> Missing dependencies for neorg 8.4.0-1:
>    plenary.nvim 0.1.4 (not installed)
>    nui.nvim 0.3.0 (not installed)
> ```

Does it work if you relax the constraints for those, too?
