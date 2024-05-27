From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-gnome-theme: init at 131
Date: Mon, 27 May 2024 18:31:47 +0000
Message-ID: <314231.c2133919252@nixpkgs.nixlore.dev>
In-Reply-To: <314231@nixpkgs.nixlore.dev>
References: <314231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314231#issuecomment-2133919252
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this package is okay in terms of packaging themes, but I'm not sure whether we should accept this package (and this packaging method), because it seems that this structure cannot be directly used by a configuration tool. So actually we can't decide how to place these files.

This theme is basically a set of static CSS files, so is there some preferred way to package and use static files in nixpkgs? How is it normally done?
