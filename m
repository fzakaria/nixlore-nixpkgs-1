From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: factoriolab
Date: Thu, 19 Dec 2024 13:01:14 +0000
Message-ID: <362521.c2553837485@nixpkgs.nixlore.dev>
In-Reply-To: <362521@nixpkgs.nixlore.dev>
References: <362521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362521#issuecomment-2553837485
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure we really need a module for this. It's just a static website, which you can use any webserver to host. Since there is no configuration as far as I can see, a module would just be a very basic {nginx,caddy,traefik,...} configuration which I don't think would be to usefull since we'd have to make a lot of assumptions about systems.
