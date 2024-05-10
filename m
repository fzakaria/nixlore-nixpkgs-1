From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mealie: 1.2.0 -> 1.6.0
Date: Fri, 10 May 2024 08:49:40 +0000
Message-ID: <309671.c2104211551@nixpkgs.nixlore.dev>
In-Reply-To: <309671@nixpkgs.nixlore.dev>
References: <309671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309671#issuecomment-2104211551
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little things that should maybe be fixed now (that I missed in my first PR I think :sweat:)

BASE_URL should be defaulting to `localhost:$[cfg.mealie.port}`, as it's still using the 8080 port, that causes generated links to be faulty

Otherwise it works well !
