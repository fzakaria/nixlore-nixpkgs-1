From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wprs: init at 0-unstable-2024-10-22
Date: Sun, 27 Oct 2024 13:42:30 +0000
Message-ID: <343612.c2440029346@nixpkgs.nixlore.dev>
In-Reply-To: <343612@nixpkgs.nixlore.dev>
References: <343612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343612#issuecomment-2440029346
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sorry for being inactive. The build failed on `aarch64-linux`, see ofborg below. The full log seems lost so you may want to do a force push first.
> 
> Hi. It seems like it doesn't support arm: [wayland-transpositor/wprs#31](https://github.com/wayland-transpositor/wprs/issues/31)
> 
> given that it's wayland specific should we remove darwin as well?
> 
> ```
>     platforms = [ "x86_64-linux" ];
> ```

It's okay. Just left a comment indicating that it's not a mistake, and it's because only this architecture can build
