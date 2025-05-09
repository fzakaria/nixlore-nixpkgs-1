From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add a comment explaining why we can't use makeBinaryWrapper yet
Date: Fri, 09 May 2025 00:39:50 +0000
Message-ID: <404788.c2864779792@nixpkgs.nixlore.dev>
In-Reply-To: <404788@nixpkgs.nixlore.dev>
References: <404788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404788#issuecomment-2864779792
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this won't work either. It has to be `makeBinaryWrapper` on darwin and `makeShellWrapper` on linux
