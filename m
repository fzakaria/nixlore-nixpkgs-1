From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.05] docker: move default from 24.x to 25.x, docker_24 mark as vulnerable, docker_{25,26}: bump
Date: Mon, 05 Aug 2024 14:53:52 +0000
Message-ID: <330861.c2269272870@nixpkgs.nixlore.dev>
In-Reply-To: <330861@nixpkgs.nixlore.dev>
References: <330861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330861#issuecomment-2269272870
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what happened is that the docker cli version was updated to 25.0.6 but the hash wasn't updated, so Hydra is likely still using the source for 25.0.5. As far as I can see the cli version 25.0.6 never existed.
