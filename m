From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaphor: fix and standardize schema path
Date: Fri, 27 Jun 2025 03:31:36 +0000
Message-ID: <420165.c3011368180@nixpkgs.nixlore.dev>
In-Reply-To: <420165@nixpkgs.nixlore.dev>
References: <420165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420165#issuecomment-3011368180
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One nit: we can expose `GSCHEMA_PATH` outside of `postInstall` like so:

Your proposed method needs to be overridden when override `version` or `pname`.
