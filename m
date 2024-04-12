From: "ericoporto" <ericoporto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adventure-games-studio: init at 3.6.1.23
Date: Fri, 12 Apr 2024 18:55:16 +0000
Message-ID: <303177.c2052327672@nixpkgs.nixlore.dev>
In-Reply-To: <303177@nixpkgs.nixlore.dev>
References: <303177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303177#issuecomment-2052327672
X-GitHub-Login: ericoporto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry, I am not very familiar with Nix, I see it's fetching the debian build instead of building from source. Is this correct? I also see it has SDL2_sound there. I don't remember the details right now but I think the debian we build already includes SDL2_sound statically linked, simply because it wasn't available as a package in lots of distributions.
