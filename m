From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-matter-server: include server extra
Date: Wed, 25 Oct 2023 16:04:22 +0000
Message-ID: <262521.c1779603718@nixpkgs.nixlore.dev>
In-Reply-To: <262521@nixpkgs.nixlore.dev>
References: <262521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262521#issuecomment-1779603718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chip packages have broken namespacing, which is the reason nothing works. I've worked around that now, but I'm not sure whether that breaks anything.

 They also require write access to `/data`, so using it requires a runtime environment, that provides that, probably through `BindPaths=/var/lib/matter-server:/data`.
