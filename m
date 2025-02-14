From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Fri, 14 Feb 2025 17:34:14 +0000
Message-ID: <352330.c2659904052@nixpkgs.nixlore.dev>
In-Reply-To: <352330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#issuecomment-2659904052
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should wrap **all** the plugins, I'd assume the user not to use all of them by default. But that's debatable, I'm open to add them if you think I'm wrong on that one.

I agree. To my understanding, the plugins listed on the README.md are just examples of wallpaper programs one can use and `swaybg` is just the one that is hard-coded as a fallback.

Also I think you can only have one command set a time anyways.
