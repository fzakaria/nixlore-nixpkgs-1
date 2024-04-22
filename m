From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 23:20:58 +0000
Message-ID: <304943.c2071110646@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2071110646
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nyabinary I think the steamcmd downloads will want to put them in the `Steam mods location` in settings. it says it saved to your equivalent of the steam mods folder but obviously yeah isn't showing them.
> 
> if you go back to settings and autodetect will it detect the path? what if you hit refresh on the bottom right?
> 
> current commit fixes the window crashing on keypress thing
> 
> unless somebody else objects id want to just get this in & working at the current rimsort version, and then can upstream anything that makes sense to upstream, and then remove my patches after that

![image](https://github.com/NixOS/nixpkgs/assets/97130632/54106d2e-2cf8-4e44-ad0a-57bee9d79e87)
Yeah, it seems like it wants to download to the rimsort location for some reason instead of the mod location I set it to.
