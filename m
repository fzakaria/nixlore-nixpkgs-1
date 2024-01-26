From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restore ability to chown in fakeRootCommands for dockerTools.buildLayeredImage
Date: Fri, 26 Jan 2024 10:23:40 +0000
Message-ID: <283300.c1911811858@nixpkgs.nixlore.dev>
In-Reply-To: <283300@nixpkgs.nixlore.dev>
References: <283300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283300#issuecomment-1911811858
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure which one is better. proot -> fakeroot was in use before, so I'd say it's better tested at this point.
