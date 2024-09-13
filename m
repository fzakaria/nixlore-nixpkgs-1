From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Fri, 13 Sep 2024 07:41:23 +0000
Message-ID: <326699.c2348253508@nixpkgs.nixlore.dev>
In-Reply-To: <326699@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#issuecomment-2348253508
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the delay. This LGTM for the most part, but i think this expression risks being bumped down to SDL2 by nix-update or r-ryantm. Could you set updateScript?
