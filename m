From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Contributors for catppucin, why cant you just agree on a default across packages?
Date: Tue, 26 Mar 2024 13:21:49 +0000
Message-ID: <298926.c2020417307@nixpkgs.nixlore.dev>
In-Reply-To: <298926@nixpkgs.nixlore.dev>
References: <298926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2020417307
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also btw there's the catppuccin package... which like... why? it just has a bunch of fetch from github... I didnt get the point... It doesnt configure some stuff like waybar for example.

It just fetches them for you. You are responsible for the rest of configuration. See home-manager for some options to embedded your theme.

Of course, the structure of this package may indeed be better adjusted, such as becoming a package set.
