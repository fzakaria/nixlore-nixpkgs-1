From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Fri, 27 Sep 2024 09:37:37 +0000
Message-ID: <339059.c2378868933@nixpkgs.nixlore.dev>
In-Reply-To: <339059@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#issuecomment-2378868933
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a nixos module wouldn't help those using `nix run nixpkgs#ente-auth` with the runtime dependency on `xdg-user-dirs`.

Isn't adding it to `PATH` using `makeWrapper` and `wrapProgram` the right approach here?
